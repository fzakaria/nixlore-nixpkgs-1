From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Fri, 05 Jan 2024 18:56:21 +0000
Message-ID: <278982.c1879126663@nixpkgs.nixlore.dev>
In-Reply-To: <278982@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#issuecomment-1879126663
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem with openssl - solved
I'm still tryin to figure out how to install openssl...

<pre>
Jan 05 19:55:40 netbox gunicorn[21935]: Traceback (most recent call last):
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/2cpaym60w5gm96wbfj4bwm0802q16py6-python3.11-gunicorn-21.2.0/lib/python3.11/site-packages/gunicorn/arbiter.py", line 609, in spawn_worker
Jan 05 19:55:40 netbox gunicorn[21935]:     worker.init_process()
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/2cpaym60w5gm96wbfj4bwm0802q16py6-python3.11-gunicorn-21.2.0/lib/python3.11/site-packages/gunicorn/workers/base.py", line 134, in init_process
Jan 05 19:55:40 netbox gunicorn[21935]:     self.load_wsgi()
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/2cpaym60w5gm96wbfj4bwm0802q16py6-python3.11-gunicorn-21.2.0/lib/python3.11/site-packages/gunicorn/workers/base.py", line 146, in load_wsgi
Jan 05 19:55:40 netbox gunicorn[21935]:     self.wsgi = self.app.wsgi()
Jan 05 19:55:40 netbox gunicorn[21935]:                 ^^^^^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/2cpaym60w5gm96wbfj4bwm0802q16py6-python3.11-gunicorn-21.2.0/lib/python3.11/site-packages/gunicorn/app/base.py", line 67, in wsgi
Jan 05 19:55:40 netbox gunicorn[21935]:     self.callable = self.load()
Jan 05 19:55:40 netbox gunicorn[21935]:                     ^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/2cpaym60w5gm96wbfj4bwm0802q16py6-python3.11-gunicorn-21.2.0/lib/python3.11/site-packages/gunicorn/app/wsgiapp.py", line 58, in load
Jan 05 19:55:40 netbox gunicorn[21935]:     return self.load_wsgiapp()
Jan 05 19:55:40 netbox gunicorn[21935]:            ^^^^^^^^^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/2cpaym60w5gm96wbfj4bwm0802q16py6-python3.11-gunicorn-21.2.0/lib/python3.11/site-packages/gunicorn/app/wsgiapp.py", line 48, in load_wsgiapp
Jan 05 19:55:40 netbox gunicorn[21935]:     return util.import_app(self.app_uri)
Jan 05 19:55:40 netbox gunicorn[21935]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/2cpaym60w5gm96wbfj4bwm0802q16py6-python3.11-gunicorn-21.2.0/lib/python3.11/site-packages/gunicorn/util.py", line 371, in import_app
Jan 05 19:55:40 netbox gunicorn[21935]:     mod = importlib.import_module(module)
Jan 05 19:55:40 netbox gunicorn[21935]:           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/importlib/__init__.py", line 126, in import_module
Jan 05 19:55:40 netbox gunicorn[21935]:     return _bootstrap._gcd_import(name[level:], package, level)
Jan 05 19:55:40 netbox gunicorn[21935]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap_external>", line 940, in exec_module
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/8rag7izykzf0ksyv3m7pal1c6wdf3qnj-peering-manager-1.8.2/opt/peering-manager/peering_manager/wsgi.py", line 16, in <module>
Jan 05 19:55:40 netbox gunicorn[21935]:     application = get_wsgi_application()
Jan 05 19:55:40 netbox gunicorn[21935]:                   ^^^^^^^^^^^^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/yqxwxb7a1y1zj0fwi4ra4fzbjlpbvk6q-python3.11-Django-4.2.7/lib/python3.11/site-packages/django/core/wsgi.py", line 13, in get_wsgi_application
Jan 05 19:55:40 netbox gunicorn[21935]:     return WSGIHandler()
Jan 05 19:55:40 netbox gunicorn[21935]:            ^^^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/yqxwxb7a1y1zj0fwi4ra4fzbjlpbvk6q-python3.11-Django-4.2.7/lib/python3.11/site-packages/django/core/handlers/wsgi.py", line 118, in __init__
Jan 05 19:55:40 netbox gunicorn[21935]:     self.load_middleware()
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/yqxwxb7a1y1zj0fwi4ra4fzbjlpbvk6q-python3.11-Django-4.2.7/lib/python3.11/site-packages/django/core/handlers/base.py", line 40, in load_middleware
Jan 05 19:55:40 netbox gunicorn[21935]:     middleware = import_string(middleware_path)
Jan 05 19:55:40 netbox gunicorn[21935]:                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/yqxwxb7a1y1zj0fwi4ra4fzbjlpbvk6q-python3.11-Django-4.2.7/lib/python3.11/site-packages/django/utils/module_loading.py", line 30, in import_string
Jan 05 19:55:40 netbox gunicorn[21935]:     return cached_import(module_path, class_name)
Jan 05 19:55:40 netbox gunicorn[21935]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/yqxwxb7a1y1zj0fwi4ra4fzbjlpbvk6q-python3.11-Django-4.2.7/lib/python3.11/site-packages/django/utils/module_loading.py", line 15, in cached_import
Jan 05 19:55:40 netbox gunicorn[21935]:     module = import_module(module_path)
Jan 05 19:55:40 netbox gunicorn[21935]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/importlib/__init__.py", line 126, in import_module
Jan 05 19:55:40 netbox gunicorn[21935]:     return _bootstrap._gcd_import(name[level:], package, level)
Jan 05 19:55:40 netbox gunicorn[21935]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap_external>", line 940, in exec_module
Jan 05 19:55:40 netbox gunicorn[21935]:   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/2x272drmdsldbzqb7p1qhm0k3g13ybgn-python3.11-mozilla-django-oidc-2.0.0/lib/python3.11/site-packages/mozilla_django_oidc/middleware.py", line 12, in <module>
Jan 05 19:55:40 netbox gunicorn[21935]:     from mozilla_django_oidc.auth import OIDCAuthenticationBackend
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/2x272drmdsldbzqb7p1qhm0k3g13ybgn-python3.11-mozilla-django-oidc-2.0.0/lib/python3.11/site-packages/mozilla_django_oidc/auth.py", line 15, in <module>
Jan 05 19:55:40 netbox gunicorn[21935]:     from josepy.b64 import b64decode
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/bb2ah9gvjpv7fdn4hdacfvigh9j1vmc7-python3.11-josepy-1.13.0/lib/python3.11/site-packages/josepy/__init__.py", line 40, in <module>
Jan 05 19:55:40 netbox gunicorn[21935]:     from josepy.json_util import (
Jan 05 19:55:40 netbox gunicorn[21935]:   File "/nix/store/bb2ah9gvjpv7fdn4hdacfvigh9j1vmc7-python3.11-josepy-1.13.0/lib/python3.11/site-packages/josepy/json_util.py", line 14, in <module>
Jan 05 19:55:40 netbox gunicorn[21935]:     from OpenSSL import crypto
Jan 05 19:55:40 netbox gunicorn[21935]: ModuleNotFoundError: No module named 'OpenSSL'
</pre>
Shouldn't this be a dependency of `josepy` already?
