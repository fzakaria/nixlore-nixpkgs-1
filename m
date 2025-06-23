From: "Jonas-Sander" <Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: Endless loading / service not responding after some usage
Date: Mon, 23 Jun 2025 14:00:32 +0000
Message-ID: <419274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419274
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Sometimes Paperless will just load endlessly and not respond anymore. Even curling on the machine running the service will not generate a response. When trying to restart the service (`systemctl restart paperless-*`) it takes a while and the `paperless-web` needs to be killed via SIGKILL because it's not responding anymore:
```
Jun 23 15:46:51 nixsv systemd[1]: paperless-web.service: Killing process 1125 (granian asginl ) with signal SIGKILL.
Jun 23 15:46:51 nixsv systemd[1]: paperless-web.service: State 'stop-sigterm' timed out. Killing.
```

Restarting the services doesn't help reliably, I often reboot the whole server if this issue occurs.

Note: This time in the logs it says `database is locked`. I had the error occuring without this error as well before I think. I also tried settings `services.paperless.database.createLocally = true;` but this also didn't help.

I've create the issue originally in the paperless repo https://github.com/paperless-ngx/paperless-ngx/discussions/9920 but this might or might not be a nixos specific issue.

@oddlama seems to have traced it back to when paperless switched away from `gunicorn` to `granian` (see referenced issue / discussion).   

The active maintainer of paperless-ngx believes that this is nixos specific, so that's why I'm creating this issue here.

Maybe related to https://github.com/NixOS/nixpkgs/issues/414214

### Steps to reproduce

No clear path to reproduction. After some usage it just locks up for me. Originally I said it locks up when logging out and logging back in, but this is not really the case, there seems no clear path to reproduction.

This is my paperless config:
```nix
  services.paperless = {
    enable = true;
    consumptionDirIsPublic = true;
    port = 8010;
    passwordFile = config.sops.secrets.paperless_superuser_password.path;

    dataDir = "/mnt/sandisk-2tb-ssd/services/paperless/data";
    mediaDir = "/mnt/sandisk-2tb-ssd/services/paperless/media";
    consumptionDir = "/mnt/sandisk-2tb-ssd/services/paperless/consume";

    address = "0.0.0.0";
    settings = {
      # Needed for CSRF etc
      PAPERLESS_URL = "https://paperless.my-domain.com";
      PAPERLESS_CSRF_TRUSTED_ORIGIN = "https://paperless.my-domain.com";
      PAPERLESS_CORS_ALLOWED_HOSTS = "http://localhost:8010,https://paperless.my-domain.com";
      # invalidate_digital_signatures
      # Needed to import docs with digital signature.
      # As paperless keeps the original anyways we can ignore this error.
      # See: https://github.com/paperless-ngx/paperless-ngx/discussions/4047
      #
      # continue_on_soft_render_error
      # Needed to import / process some pdfs of mine.
      # See: https://docs.paperless-ngx.com/troubleshooting/#consumption-fails-with-ghostscript-pdfa-rendering-failed
      # Not sure if one can just turn it back off after importing the file which causes an error.
      PAPERLESS_OCR_USER_ARGS = {
        invalidate_digital_signatures = true;
        continue_on_soft_render_error = true;
      };
      # Use this variable to set a timezone for the Paperless Docker containers. If not specified, defaults to UTC.
      PAPERLESS_TIME_ZONE = "Europe/Berlin";
      PAPERLESS_OCR_LANGUAGE = "deu+eng";
      PAPERLESS_FILENAME_FORMAT = "{{ owner_username }}/{{ correspondent }}/{{ created }} {{ title }}";
      PAPERLESS_FILENAME_FORMAT_REMOVE_NONE = true;
      PAPERLESS_ADMIN_USER = "foo";
      PAPERLESS_NUMBER_OF_SUGGESTED_DATES = 8;
      # Used so that I can put files for a user into /consume/userA
      PAPERLESS_CONSUMER_RECURSIVE = true;
    };
  };
```

### Expected behaviour

It should not lock up and continue working.

### Screenshots

_No response_

### Relevant log output

```console
Jun 23 15:50:00 nixsv celery[4777]: [2025-06-23 15:50:00,097] [INFO] [celery.app.trace] Task paperless_mail.tasks.process_mail_accounts[44dbaee2-fd3b-4c04-a7ec-f613d3f4d7e4] succeeded in 0.05396621599993523s: 'No new documents were added.'
Jun 23 15:50:00 nixsv celery[4674]: [2025-06-23 15:50:00,036] [INFO] [celery.worker.strategy] Task paperless_mail.tasks.process_mail_accounts[44dbaee2-fd3b-4c04-a7ec-f613d3f4d7e4] received
Jun 23 15:50:00 nixsv celery[4668]: [2025-06-23 15:50:00,004] [INFO] [celery.beat] Scheduler: Sending due task Check all e-mail accounts (paperless_mail.tasks.process_mail_accounts)
Jun 23 15:47:13 nixsv paperless-web-start[4683]:   warnings.warn(
Jun 23 15:47:13 nixsv paperless-web-start[4683]: /nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/http/response.py:517: Warning: StreamingHttpResponse must consume synchronous iterators in order to serve them asynchronously. Use an asynchronous iterator instead.
Jun 23 15:47:00 nixsv celery[4674]: [2025-06-23 15:47:00,535] [INFO] [celery.apps.worker] celery@nixsv ready.
Jun 23 15:47:00 nixsv celery[4674]: [2025-06-23 15:47:00,482] [INFO] [celery.worker.consumer.mingle] mingle: all alone
Jun 23 15:46:59 nixsv celery[4674]: [2025-06-23 15:46:59,468] [INFO] [celery.worker.consumer.mingle] mingle: searching for neighbors
Jun 23 15:46:59 nixsv celery[4674]: [2025-06-23 15:46:59,463] [INFO] [celery.worker.consumer.connection] Connected to redis+socket:///run/redis-paperless/redis.sock
Jun 23 15:46:59 nixsv celery[4674]:   . paperless_mail.tasks.process_mail_accounts
Jun 23 15:46:59 nixsv celery[4674]:   . paperless_mail.mail.error_callback
Jun 23 15:46:59 nixsv celery[4674]:   . paperless_mail.mail.apply_mail_action
Jun 23 15:46:59 nixsv celery[4674]:   . documents.tasks.update_document_content_maybe_archive_file
Jun 23 15:46:59 nixsv celery[4674]:   . documents.tasks.train_classifier
Jun 23 15:46:59 nixsv celery[4674]:   . documents.tasks.sanity_check
Jun 23 15:46:59 nixsv celery[4674]:   . documents.tasks.index_optimize
Jun 23 15:46:59 nixsv celery[4674]:   . documents.tasks.empty_trash
Jun 23 15:46:59 nixsv celery[4674]:   . documents.tasks.consume_file
Jun 23 15:46:59 nixsv celery[4674]:   . documents.tasks.check_scheduled_workflows
Jun 23 15:46:59 nixsv celery[4674]:   . documents.tasks.bulk_update_documents
Jun 23 15:46:59 nixsv celery[4674]:   . documents.signals.handlers.send_webhook
Jun 23 15:46:59 nixsv celery[4674]:   . documents.bulk_edit.delete
Jun 23 15:46:59 nixsv celery[4674]: [tasks]
Jun 23 15:46:59 nixsv celery[4674]:                 
Jun 23 15:46:59 nixsv celery[4674]:                 .> celery           exchange=celery(direct) key=celery
Jun 23 15:46:59 nixsv celery[4674]:  -------------- [queues]
Jun 23 15:46:59 nixsv celery[4674]: --- ***** -----
Jun 23 15:46:59 nixsv celery[4674]: -- ******* ---- .> task events: ON
Jun 23 15:46:59 nixsv celery[4674]: - *** --- * --- .> concurrency: 1 (prefork)
Jun 23 15:46:59 nixsv celery[4674]: - ** ---------- .> results:
Jun 23 15:46:59 nixsv celery[4674]: - ** ---------- .> transport:   redis+socket:///run/redis-paperless/redis.sock
Jun 23 15:46:59 nixsv celery[4674]: - ** ---------- .> app:         paperless:0x7fb8b547e6c0
Jun 23 15:46:59 nixsv celery[4674]: - ** ---------- [config]
Jun 23 15:46:59 nixsv celery[4674]: - *** --- * ---
Jun 23 15:46:59 nixsv celery[4674]: -- ******* ---- Linux-6.12.29-x86_64-with-glibc2.40 2025-06-23 15:46:59
Jun 23 15:46:59 nixsv celery[4674]: --- ***** -----
Jun 23 15:46:59 nixsv celery[4674]:  -------------- celery@nixsv v5.5.2 (immunity)
Jun 23 15:46:59 nixsv celery[4674]:  
Jun 23 15:46:59 nixsv celery[4668]: [2025-06-23 15:46:59,068] [INFO] [celery.beat] beat: Starting...
Jun 23 15:46:58 nixsv paperless-ngx[4673]: [2025-06-23 15:46:58,320] [INFO] [paperless.management.consumer] Using inotify to watch directory for changes: /mnt/sandisk-2tb-ssd/services/paperless/consume
Jun 23 15:46:53 nixsv paperless-web-start[4675]: [INFO] Spawning worker-1 with PID: 4683
Jun 23 15:46:53 nixsv paperless-web-start[4675]: [INFO] Listening at: http://0.0.0.0:8010
Jun 23 15:46:53 nixsv paperless-web-start[4675]: [INFO] Starting granian (main PID: 4675)
Jun 23 15:46:52 nixsv systemd[1]: Started Paperless web server.
Jun 23 15:46:52 nixsv systemd[1]: Started Paperless Celery Workers.
Jun 23 15:46:52 nixsv systemd[1]: Started Paperless document consumer.
Jun 23 15:46:52 nixsv systemd[1]: Started Paperless Celery Beat.
Jun 23 15:46:52 nixsv systemd[1]: Starting Paperless Celery Beat...
Jun 23 15:46:52 nixsv systemd[1]: paperless-scheduler.service: Consumed 9.755s CPU time, 144M memory peak, 28.8M read from disk, 3.3M written to disk.
Jun 23 15:46:52 nixsv systemd[1]: Stopped Paperless Celery Beat.
Jun 23 15:46:52 nixsv systemd[1]: paperless-scheduler.service: Deactivated successfully.
Jun 23 15:46:51 nixsv celery[1099]:     . maxinterval -> 5.00 minutes (300s)
Jun 23 15:46:51 nixsv celery[1099]:     . logfile -> [stderr]@%INFO
Jun 23 15:46:51 nixsv celery[1099]:     . db -> /mnt/sandisk-2tb-ssd/services/paperless/data/celerybeat-schedule.db
Jun 23 15:46:51 nixsv celery[1099]:     . scheduler -> celery.beat.PersistentScheduler
Jun 23 15:46:51 nixsv celery[1099]:     . loader -> celery.loaders.app.AppLoader
Jun 23 15:46:51 nixsv celery[1099]:     . broker -> redis+socket:///run/redis-paperless/redis.sock
Jun 23 15:46:51 nixsv celery[1099]: Configuration ->
Jun 23 15:46:51 nixsv celery[1099]: LocalTime -> 2025-06-23 14:12:05
Jun 23 15:46:51 nixsv celery[1099]: __    -    ... __   -        _
Jun 23 15:46:51 nixsv celery[1099]: celery beat v5.5.2 (immunity) is starting.
Jun 23 15:46:51 nixsv systemd[1]: Stopping Paperless Celery Beat...
Jun 23 15:46:51 nixsv systemd[1]: paperless-web.service: Consumed 29.993s CPU time, 194.9M memory peak, 41M read from disk, 26.4K incoming IP traffic, 1M outgoing IP traffic.
Jun 23 15:46:51 nixsv systemd[1]: Stopped Paperless web server.
Jun 23 15:46:51 nixsv systemd[1]: paperless-web.service: Failed with result 'timeout'.
Jun 23 15:46:51 nixsv systemd[1]: paperless-web.service: Killing process 4469 (granian asginl ) with signal SIGKILL.
Jun 23 15:46:51 nixsv systemd[1]: paperless-web.service: Main process exited, code=killed, status=9/KILL
Jun 23 15:46:51 nixsv systemd[1]: paperless-web.service: Killing process 4469 (granian asginl ) with signal SIGKILL.
Jun 23 15:46:51 nixsv systemd[1]: paperless-web.service: Killing process 1802 (granian asginl ) with signal SIGKILL.
Jun 23 15:46:51 nixsv systemd[1]: paperless-web.service: Killing process 1800 (granian asginl ) with signal SIGKILL.
Jun 23 15:46:51 nixsv systemd[1]: paperless-web.service: Killing process 1125 (granian asginl ) with signal SIGKILL.
Jun 23 15:46:51 nixsv systemd[1]: paperless-web.service: State 'stop-sigterm' timed out. Killing.
Jun 23 15:45:23 nixsv systemd[1]: paperless-task-queue.service: Consumed 38.157s CPU time, 487.4M memory peak, 154M read from disk, 10.1M written to disk.
Jun 23 15:45:23 nixsv systemd[1]: Stopped Paperless Celery Workers.
Jun 23 15:45:23 nixsv systemd[1]: paperless-task-queue.service: Deactivated successfully.
Jun 23 15:45:21 nixsv systemd[1]: paperless-consumer.service: Consumed 7.605s CPU time, 136.6M memory peak, 34.1M read from disk, 504K written to disk.
Jun 23 15:45:21 nixsv systemd[1]: Stopped Paperless document consumer.
Jun 23 15:45:21 nixsv systemd[1]: paperless-consumer.service: Deactivated successfully.
Jun 23 15:45:21 nixsv systemd[1]: Stopping Paperless Celery Workers...
Jun 23 15:45:21 nixsv celery[1123]: worker: Warm shutdown (MainProcess)
Jun 23 15:45:21 nixsv systemd[1]: Stopping Paperless web server...
Jun 23 15:45:21 nixsv paperless-web-start[1125]: [INFO] Shutting down granian
Jun 23 15:45:21 nixsv systemd[1]: Stopping Paperless document consumer...
Jun 23 15:40:45 nixsv celery[1123]: django.db.utils.OperationalError: database is locked
Jun 23 15:40:45 nixsv celery[1123]:            ^^^^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:45 nixsv celery[1123]:     return self.connection.commit()
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/backends/base/base.py", line 302, in _commit
Jun 23 15:40:45 nixsv celery[1123]:     raise dj_exc_value.with_traceback(traceback) from exc_value
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/utils.py", line 91, in __exit__
Jun 23 15:40:45 nixsv celery[1123]:                                             ^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:45 nixsv celery[1123]:     with debug_transaction(self, "COMMIT"), self.wrap_database_errors:
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/backends/base/base.py", line 301, in _commit
Jun 23 15:40:45 nixsv celery[1123]:     self._commit()
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/backends/base/base.py", line 326, in commit
Jun 23 15:40:45 nixsv celery[1123]:            ^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:45 nixsv celery[1123]:     return func(*args, **kwargs)
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/utils/asyncio.py", line 26, in inner
Jun 23 15:40:45 nixsv celery[1123]:     connection.commit()
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/transaction.py", line 263, in __exit__
Jun 23 15:40:45 nixsv celery[1123]:          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:45 nixsv celery[1123]:     with transaction.atomic(using=self.db):
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/models/query.py", line 953, in get_or_create
Jun 23 15:40:45 nixsv celery[1123]:                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:45 nixsv celery[1123]:     obj, created = self.using(using).get_or_create(task_id=task_id,
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/mrrzsxraw26a1syj0w7rl8hk4353g9ng-python3.12-django-celery-results-2.5.1/lib/python3.12/site-packages/django_celery_results/managers.py", line 164, in store_result
Jun 23 15:40:45 nixsv celery[1123]:            ^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:45 nixsv celery[1123]:     return fun(*args, **kwargs)
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/mrrzsxraw26a1syj0w7rl8hk4353g9ng-python3.12-django-celery-results-2.5.1/lib/python3.12/site-packages/django_celery_results/managers.py", line 42, in _inner
Jun 23 15:40:45 nixsv celery[1123]:     self.TaskModel._default_manager.store_result(**task_props)
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/mrrzsxraw26a1syj0w7rl8hk4353g9ng-python3.12-django-celery-results-2.5.1/lib/python3.12/site-packages/django_celery_results/backends/database.py", line 147, in _store_result
Jun 23 15:40:45 nixsv celery[1123]:     self._store_result(task_id, result, state, traceback,
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/5ba44ivlcbnnfvg0axs2jp7ncpik5xir-python3.12-celery-5.5.2/lib/python3.12/site-packages/celery/backends/base.py", line 526, in store_result
Jun 23 15:40:45 nixsv celery[1123]:     self.store_result(task_id, exc, state,
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/5ba44ivlcbnnfvg0axs2jp7ncpik5xir-python3.12-celery-5.5.2/lib/python3.12/site-packages/celery/backends/base.py", line 167, in mark_as_failure
Jun 23 15:40:45 nixsv celery[1123]:     self.task.backend.mark_as_failure(
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/5ba44ivlcbnnfvg0axs2jp7ncpik5xir-python3.12-celery-5.5.2/lib/python3.12/site-packages/celery/worker/request.py", line 624, in on_failure
Jun 23 15:40:45 nixsv celery[1123]:     fun(*args, **kwargs)
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/6ih5ayfimw7x5lq8ln01i8wjhnl9afkv-python3.12-billiard-4.2.1/lib/python3.12/site-packages/billiard/pool.py", line 1794, in safe_apply_callback
Jun 23 15:40:45 nixsv celery[1123]: Traceback (most recent call last):
Jun 23 15:40:45 nixsv celery[1123]: The above exception was the direct cause of the following exception:
Jun 23 15:40:45 nixsv celery[1123]: sqlite3.OperationalError: database is locked
Jun 23 15:40:45 nixsv celery[1123]:            ^^^^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:45 nixsv celery[1123]:     return self.connection.commit()
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/backends/base/base.py", line 302, in _commit
Jun 23 15:40:45 nixsv celery[1123]: Traceback (most recent call last):
Jun 23 15:40:45 nixsv celery[1123]: During handling of the above exception, another exception occurred:
Jun 23 15:40:45 nixsv celery[1123]: django_celery_results.models.TaskResult.DoesNotExist: TaskResult matching query does not exist.
Jun 23 15:40:45 nixsv celery[1123]:     raise self.model.DoesNotExist(
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/models/query.py", line 649, in get
Jun 23 15:40:45 nixsv celery[1123]:            ^^^^^^^^^^^^^^^^^^
Jun 23 15:40:45 nixsv celery[1123]:     return self.get(**kwargs), False
Jun 23 15:40:45 nixsv celery[1123]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/models/query.py", line 948, in get_or_create
Jun 23 15:40:45 nixsv celery[1123]: Traceback (most recent call last):
Jun 23 15:40:45 nixsv celery[1123]: [2025-06-23 15:40:45,440: ERROR/MainProcess] Pool callback raised exception: OperationalError('database is locked')
Jun 23 15:40:15 nixsv celery[4227]:   warn(RuntimeWarning(
Jun 23 15:40:15 nixsv celery[4227]: django.db.utils.OperationalError: database is locked
Jun 23 15:40:15 nixsv celery[4227]:            ^^^^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:15 nixsv celery[4227]:     return self.connection.commit()
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/backends/base/base.py", line 302, in _commit
Jun 23 15:40:15 nixsv celery[4227]:     raise dj_exc_value.with_traceback(traceback) from exc_value
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/utils.py", line 91, in __exit__
Jun 23 15:40:15 nixsv celery[4227]:                                             ^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:15 nixsv celery[4227]:     with debug_transaction(self, "COMMIT"), self.wrap_database_errors:
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/backends/base/base.py", line 301, in _commit
Jun 23 15:40:15 nixsv celery[4227]:     self._commit()
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/backends/base/base.py", line 326, in commit
Jun 23 15:40:15 nixsv celery[4227]:            ^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:15 nixsv celery[4227]:     return func(*args, **kwargs)
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/utils/asyncio.py", line 26, in inner
Jun 23 15:40:15 nixsv celery[4227]:     connection.commit()
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/transaction.py", line 263, in __exit__
Jun 23 15:40:15 nixsv celery[4227]:          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:15 nixsv celery[4227]:     with transaction.atomic(using=self.db):
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/models/query.py", line 953, in get_or_create
Jun 23 15:40:15 nixsv celery[4227]:                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:15 nixsv celery[4227]:     obj, created = self.using(using).get_or_create(task_id=task_id,
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/mrrzsxraw26a1syj0w7rl8hk4353g9ng-python3.12-django-celery-results-2.5.1/lib/python3.12/site-packages/django_celery_results/managers.py", line 164, in store_result
Jun 23 15:40:15 nixsv celery[4227]:            ^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:15 nixsv celery[4227]:     return fun(*args, **kwargs)
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/mrrzsxraw26a1syj0w7rl8hk4353g9ng-python3.12-django-celery-results-2.5.1/lib/python3.12/site-packages/django_celery_results/managers.py", line 42, in _inner
Jun 23 15:40:15 nixsv celery[4227]:     self.TaskModel._default_manager.store_result(**task_props)
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/mrrzsxraw26a1syj0w7rl8hk4353g9ng-python3.12-django-celery-results-2.5.1/lib/python3.12/site-packages/django_celery_results/backends/database.py", line 147, in _store_result
Jun 23 15:40:15 nixsv celery[4227]:     self._store_result(task_id, result, state, traceback,
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/5ba44ivlcbnnfvg0axs2jp7ncpik5xir-python3.12-celery-5.5.2/lib/python3.12/site-packages/celery/backends/base.py", line 526, in store_result
Jun 23 15:40:15 nixsv celery[4227]:     task.backend.store_result(
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/5ba44ivlcbnnfvg0axs2jp7ncpik5xir-python3.12-celery-5.5.2/lib/python3.12/site-packages/celery/app/trace.py", line 443, in trace_task
Jun 23 15:40:15 nixsv celery[4227]: Traceback (most recent call last):
Jun 23 15:40:15 nixsv celery[4227]: The above exception was the direct cause of the following exception:
Jun 23 15:40:15 nixsv celery[4227]: sqlite3.OperationalError: database is locked
Jun 23 15:40:15 nixsv celery[4227]:            ^^^^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:15 nixsv celery[4227]:     return self.connection.commit()
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/backends/base/base.py", line 302, in _commit
Jun 23 15:40:15 nixsv celery[4227]: Traceback (most recent call last):
Jun 23 15:40:15 nixsv celery[4227]: During handling of the above exception, another exception occurred:
Jun 23 15:40:15 nixsv celery[4227]: django_celery_results.models.TaskResult.DoesNotExist: TaskResult matching query does not exist.
Jun 23 15:40:15 nixsv celery[4227]:     raise self.model.DoesNotExist(
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/models/query.py", line 649, in get
Jun 23 15:40:15 nixsv celery[4227]:            ^^^^^^^^^^^^^^^^^^
Jun 23 15:40:15 nixsv celery[4227]:     return self.get(**kwargs), False
Jun 23 15:40:15 nixsv celery[4227]:   File "/nix/store/cjyrsagjrsg6npj0s6cl93isf7a7c1lz-python3.12-django-5.1.9/lib/python3.12/site-packages/django/db/models/query.py", line 948, in get_or_create
Jun 23 15:40:15 nixsv celery[4227]: Traceback (most recent call last):
Jun 23 15:40:15 nixsv celery[4227]: [2025-06-23 15:40:15,177] [WARNING] [py.warnings] /nix/store/5ba44ivlcbnnfvg0axs2jp7ncpik5xir-python3.12-celery-5.5.2/lib/python3.12/site-packages/celery/app/trace.py:662: RuntimeWarning: Exception raised outside body: OperationalError('database is locked'):
Jun 23 15:40:00 nixsv celery[1123]: [2025-06-23 15:40:00,020] [INFO] [celery.worker.strategy] Task paperless_mail.tasks.process_mail_accounts[0981ea70-c24c-4cb9-92b8-a707782048fd] received
Jun 23 15:40:00 nixsv celery[1099]: [2025-06-23 15:40:00,005] [INFO] [celery.beat] Scheduler: Sending due task Check all e-mail accounts (paperless_mail.tasks.process_mail_accounts)
```

### Additional context

_No response_

### System metadata

[root@nixsv:~]# nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.29, NixOS, 25.11 (Xantusia), 25.11.20250520.2795c50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/p893dkrzm5rxvhnqh092prgi1a7dzmcy-source`


### Notify maintainers

@leona-ya 
@SuperSandro2000 
@erikarvstedt 
@Atemu 
@ctheune

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419274
