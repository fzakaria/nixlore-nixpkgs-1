From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: fix psycopg dependency
Date: Wed, 25 Oct 2023 09:05:26 +0000
Message-ID: <263168.c1778830577@nixpkgs.nixlore.dev>
In-Reply-To: <263168@nixpkgs.nixlore.dev>
References: <263168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263168#issuecomment-1778830577
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fascinating and worrying both 3.5 and 3.6 tests pass, but when I apply these changes to a prod system netbox doesn't start.
```
Oct 24 18:10:44 netbox systemd[1]: Started NetBox WSGI Service.
Oct 24 18:10:45 netbox gunicorn[166826]: [2023-10-24 18:10:45 +0200] [166826] [INFO] Starting gunicorn 20.1.0
Oct 24 18:10:45 netbox gunicorn[166826]: [2023-10-24 18:10:45 +0200] [166826] [INFO] Listening at: http://[::1]:8001 (166826)
Oct 24 18:10:45 netbox gunicorn[166826]: [2023-10-24 18:10:45 +0200] [166826] [INFO] Using worker: sync
Oct 24 18:10:45 netbox gunicorn[166827]: [2023-10-24 18:10:45 +0200] [166827] [INFO] Booting worker with pid: 166827
Oct 24 18:10:45 netbox gunicorn[166827]: [2023-10-24 18:10:45 +0200] [166827] [ERROR] Exception in worker process
Oct 24 18:10:45 netbox gunicorn[166827]: Traceback (most recent call last):
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/5dvkjr7q7qzl6bxbiw3v0c9vbchbdhwr-python3.10-gunicorn-20.1.0/lib/python3.10/site-packages/gunicorn/arbiter.py", line 589, in spawn_worker
Oct 24 18:10:45 netbox gunicorn[166827]:     worker.init_process()
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/5dvkjr7q7qzl6bxbiw3v0c9vbchbdhwr-python3.10-gunicorn-20.1.0/lib/python3.10/site-packages/gunicorn/workers/base.py", line 134, in init_process
Oct 24 18:10:45 netbox gunicorn[166827]:     self.load_wsgi()
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/5dvkjr7q7qzl6bxbiw3v0c9vbchbdhwr-python3.10-gunicorn-20.1.0/lib/python3.10/site-packages/gunicorn/workers/base.py", line 146, in load_wsgi
Oct 24 18:10:45 netbox gunicorn[166827]:     self.wsgi = self.app.wsgi()
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/5dvkjr7q7qzl6bxbiw3v0c9vbchbdhwr-python3.10-gunicorn-20.1.0/lib/python3.10/site-packages/gunicorn/app/base.py", line 67, in wsgi
Oct 24 18:10:45 netbox gunicorn[166827]:     self.callable = self.load()
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/5dvkjr7q7qzl6bxbiw3v0c9vbchbdhwr-python3.10-gunicorn-20.1.0/lib/python3.10/site-packages/gunicorn/app/wsgiapp.py", line 58, in load
Oct 24 18:10:45 netbox gunicorn[166827]:     return self.load_wsgiapp()
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/5dvkjr7q7qzl6bxbiw3v0c9vbchbdhwr-python3.10-gunicorn-20.1.0/lib/python3.10/site-packages/gunicorn/app/wsgiapp.py", line 48, in load_wsgiapp
Oct 24 18:10:45 netbox gunicorn[166827]:     return util.import_app(self.app_uri)
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/5dvkjr7q7qzl6bxbiw3v0c9vbchbdhwr-python3.10-gunicorn-20.1.0/lib/python3.10/site-packages/gunicorn/util.py", line 359, in import_app
Oct 24 18:10:45 netbox gunicorn[166827]:     mod = importlib.import_module(module)
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/5ywaphn9qls4161gv3j1081hnmshdqka-python3-3.10.13/lib/python3.10/importlib/__init__.py", line 126, in import_module
Oct 24 18:10:45 netbox gunicorn[166827]:     return _bootstrap._gcd_import(name[level:], package, level)
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/1bir42s5v5yh3il1dzcwzq7rvqxjz1k2-netbox-3.6.3/opt/netbox/netbox/netbox/wsgi.py", line 7, in <module>
Oct 24 18:10:45 netbox gunicorn[166827]:     application = get_wsgi_application()
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/3plg5pnzsvr38pq8s364g0zlfkkrd3zw-python3.11-Django-4.2.6/lib/python3.11/site-packages/django/core/wsgi.py", line 12, in get_wsgi_application
Oct 24 18:10:45 netbox gunicorn[166827]:     django.setup(set_prefix=False)
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/3plg5pnzsvr38pq8s364g0zlfkkrd3zw-python3.11-Django-4.2.6/lib/python3.11/site-packages/django/__init__.py", line 19, in setup
Oct 24 18:10:45 netbox gunicorn[166827]:     configure_logging(settings.LOGGING_CONFIG, settings.LOGGING)
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/3plg5pnzsvr38pq8s364g0zlfkkrd3zw-python3.11-Django-4.2.6/lib/python3.11/site-packages/django/conf/__init__.py", line 102, in __getattr__
Oct 24 18:10:45 netbox gunicorn[166827]:     self._setup(name)
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/3plg5pnzsvr38pq8s364g0zlfkkrd3zw-python3.11-Django-4.2.6/lib/python3.11/site-packages/django/conf/__init__.py", line 89, in _setup
Oct 24 18:10:45 netbox gunicorn[166827]:     self._wrapped = Settings(settings_module)
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/3plg5pnzsvr38pq8s364g0zlfkkrd3zw-python3.11-Django-4.2.6/lib/python3.11/site-packages/django/conf/__init__.py", line 217, in __init__
Oct 24 18:10:45 netbox gunicorn[166827]:     mod = importlib.import_module(self.SETTINGS_MODULE)
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/5ywaphn9qls4161gv3j1081hnmshdqka-python3-3.10.13/lib/python3.10/importlib/__init__.py", line 126, in import_module
Oct 24 18:10:45 netbox gunicorn[166827]:     return _bootstrap._gcd_import(name[level:], package, level)
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
Oct 24 18:10:45 netbox gunicorn[166827]:   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/1bir42s5v5yh3il1dzcwzq7rvqxjz1k2-netbox-3.6.3/opt/netbox/netbox/netbox/settings.py", line 20, in <module>
Oct 24 18:10:45 netbox gunicorn[166827]:     from netbox.config import PARAMS
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/1bir42s5v5yh3il1dzcwzq7rvqxjz1k2-netbox-3.6.3/opt/netbox/netbox/netbox/config/__init__.py", line 8, in <module>
Oct 24 18:10:45 netbox gunicorn[166827]:     from .parameters import PARAMS
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/1bir42s5v5yh3il1dzcwzq7rvqxjz1k2-netbox-3.6.3/opt/netbox/netbox/netbox/config/parameters.py", line 2, in <module>
Oct 24 18:10:45 netbox gunicorn[166827]:     from django.contrib.postgres.forms import SimpleArrayField
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/3plg5pnzsvr38pq8s364g0zlfkkrd3zw-python3.11-Django-4.2.6/lib/python3.11/site-packages/django/contrib/postgres/forms/__init__.py", line 3, in <module>
Oct 24 18:10:45 netbox gunicorn[166827]:     from .ranges import *  # NOQA
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/3plg5pnzsvr38pq8s364g0zlfkkrd3zw-python3.11-Django-4.2.6/lib/python3.11/site-packages/django/contrib/postgres/forms/ranges.py", line 3, in <module>
Oct 24 18:10:45 netbox gunicorn[166827]:     from django.db.backends.postgresql.psycopg_any import (
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/3plg5pnzsvr38pq8s364g0zlfkkrd3zw-python3.11-Django-4.2.6/lib/python3.11/site-packages/django/db/backends/postgresql/psycopg_any.py", line 5, in <module>
Oct 24 18:10:45 netbox gunicorn[166827]:     from psycopg import ClientCursor, IsolationLevel, adapt, adapters, errors, sql
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/mf2zrql2hv20flfn2bg1ni003jb8ygzc-python3.11-psycopg-3.1.12/lib/python3.11/site-packages/psycopg/__init__.py", line 9, in <module>
Oct 24 18:10:45 netbox gunicorn[166827]:     from . import pq  # noqa: F401 import early to stabilize side effects
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/mf2zrql2hv20flfn2bg1ni003jb8ygzc-python3.11-psycopg-3.1.12/lib/python3.11/site-packages/psycopg/pq/__init__.py", line 114, in <module>
Oct 24 18:10:45 netbox gunicorn[166827]:     import_from_libpq()
Oct 24 18:10:45 netbox gunicorn[166827]:   File "/nix/store/mf2zrql2hv20flfn2bg1ni003jb8ygzc-python3.11-psycopg-3.1.12/lib/python3.11/site-packages/psycopg/pq/__init__.py", line 94, in import_from_libpq
Oct 24 18:10:45 netbox gunicorn[166827]:     __impl__ = module.__impl__
Oct 24 18:10:45 netbox gunicorn[166827]: AttributeError: module 'psycopg_c.pq' has no attribute '__impl__'
Oct 24 18:10:45 netbox gunicorn[166827]: [2023-10-24 18:10:45 +0200] [166827] [INFO] Worker exiting (pid: 166827)
Oct 24 18:10:46 netbox gunicorn[166826]: [2023-10-24 18:10:46 +0200] [166826] [INFO] Shutting down: Master
Oct 24 18:10:46 netbox gunicorn[166826]: [2023-10-24 18:10:46 +0200] [166826] [INFO] Reason: Worker failed to boot.
Oct 24 18:10:46 netbox systemd[1]: netbox.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
Oct 24 18:10:46 netbox systemd[1]: netbox.service: Failed with result 'exit-code'.
Oct 24 18:10:46 netbox systemd[1]: netbox.service: Consumed 1.335s CPU time, no IP traffic.
```
