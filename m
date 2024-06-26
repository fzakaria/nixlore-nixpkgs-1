From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paperless service fails to connect to Postgresql over IP after 2.10.1 update.
Date: Wed, 26 Jun 2024 12:17:03 +0000
Message-ID: <322596.c2191544865@nixpkgs.nixlore.dev>
In-Reply-To: <322596@nixpkgs.nixlore.dev>
References: <322596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322596#issuecomment-2191544865
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]: Traceback (most recent call last):
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/db/backends/base/base.py", line 289, in ensure_connection
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     self.connect()
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/utils/asyncio.py", line 26, in inner
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     return func(*args, **kwargs)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:            ^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/db/backends/base/base.py", line 270, in connect
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     self.connection = self.get_new_connection(conn_params)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/utils/asyncio.py", line 26, in inner
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     return func(*args, **kwargs)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:            ^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/db/backends/postgresql/base.py", line 275, in get_new_connection
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     connection = self.Database.connect(**conn_params)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/shinqbax3vnqfq3cmdppka159pp67f85-python3.11-psycopg-3.1.17/lib/python3.11/site-packages/psycopg/connection.py", line 749, in connect
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     raise last_ex.with_traceback(None)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]: psycopg.OperationalError: connection failed: server closed the connection unexpectedly
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:         This probably means the server terminated abnormally
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:         before or while processing the request.
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]: The above exception was the direct cause of the following exception:
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]: Traceback (most recent call last):
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/yi83vp9qdcay61fz0ydhznags81p1azb-paperless-ngx-2.10.1/lib/paperless-ngx/src/manage.py", line 10, in <module>
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     execute_from_command_line(sys.argv)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/core/management/__init__.py", line 442, in execute_from_command_line
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     utility.execute()
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/core/management/__init__.py", line 436, in execute
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     self.fetch_command(subcommand).run_from_argv(self.argv)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/core/management/base.py", line 412, in run_from_argv
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     self.execute(*args, **cmd_options)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/core/management/base.py", line 458, in execute
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     output = self.handle(*args, **options)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/core/management/base.py", line 106, in wrapper
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     res = handle_func(*args, **kwargs)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/core/management/commands/migrate.py", line 100, in handle
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     self.check(databases=[database])
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/core/management/base.py", line 485, in check
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     all_issues = checks.run_checks(
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:                  ^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/core/checks/registry.py", line 88, in run_checks
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     new_errors = check(app_configs=app_configs, databases=databases)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/yi83vp9qdcay61fz0ydhznags81p1azb-paperless-ngx-2.10.1/lib/paperless-ngx/src/paperless/checks.py", line 204, in audit_log_check
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     all_tables = db_conn.introspection.table_names()
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/db/backends/base/introspection.py", line 56, in table_names
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     with self.connection.cursor() as cursor:
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:          ^^^^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/utils/asyncio.py", line 26, in inner
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     return func(*args, **kwargs)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:            ^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/db/backends/base/base.py", line 330, in cursor
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     return self._cursor()
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:            ^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/db/backends/base/base.py", line 306, in _cursor
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     self.ensure_connection()
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/utils/asyncio.py", line 26, in inner
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     return func(*args, **kwargs)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:            ^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/db/backends/base/base.py", line 288, in ensure_connection
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     with self.wrap_database_errors:
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/db/utils.py", line 91, in __exit__
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     raise dj_exc_value.with_traceback(traceback) from exc_value
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/db/backends/base/base.py", line 289, in ensure_connection
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     self.connect()
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/utils/asyncio.py", line 26, in inner
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     return func(*args, **kwargs)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:            ^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/db/backends/base/base.py", line 270, in connect
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     self.connection = self.get_new_connection(conn_params)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/utils/asyncio.py", line 26, in inner
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     return func(*args, **kwargs)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:            ^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/29jn7zhcgwr8l8aqqiglr3pvzn4fvk6p-python3.11-django-4.2.12/lib/python3.11/site-packages/django/db/backends/postgresql/base.py", line 275, in get_new_connection
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     connection = self.Database.connect(**conn_params)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:   File "/nix/store/shinqbax3vnqfq3cmdppka159pp67f85-python3.11-psycopg-3.1.17/lib/python3.11/site-packages/psycopg/connection.py", line 749, in connect
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:     raise last_ex.with_traceback(None)
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]: django.db.utils.OperationalError: connection failed: server closed the connection unexpectedly
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:         This probably means the server terminated abnormally
Jun 26 15:16:22 paper paperless-scheduler-pre-start[357]:         before or while processing the request.
Jun 26 15:16:23 paper systemd[1]: paperless-scheduler.service: Control process exited, code=exited, status=1/FAILURE
Jun 26 15:16:23 paper systemd[1]: paperless-scheduler.service: Failed with result 'exit-code'.
Jun 26 15:16:23 paper systemd[1]: Failed to start Paperless Celery Beat.
Jun 26 15:16:23 paper systemd[1]: Dependency failed for Paperless document consumer.
Jun 26 15:16:23 paper systemd[1]: paperless-consumer.service: Job paperless-consumer.service/start failed with result 'dependency'.
Jun 26 15:16:23 paper systemd[1]: Dependency failed for Paperless web server.
Jun 26 15:16:23 paper systemd[1]: paperless-web.service: Job paperless-web.service/start failed with result 'dependency'.
Jun 26 15:16:23 paper systemd[1]: paperless-scheduler.service: Consumed 2.034s CPU time.
Jun 26 15:16:23 paper systemd[1]: run-credentials-paperless\x2dscheduler.service.mount: Deactivated successfully.
```
