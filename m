From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Wed, 19 Jun 2024 08:18:13 +0000
Message-ID: <262892.c2178055558@nixpkgs.nixlore.dev>
In-Reply-To: <262892@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#issuecomment-2178055558
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie Welp, after actually testing what I created this PR for, it looks like the very first URL on the page is broken:
```
Verify that each <a> element's @href URL can be reached: ['http://localhost:8080', '/any/path/search/', '/any/path/plan/', '/any/path/shopping/', '/any/path/books/', '/any/path/accounts/login/', '/any/path/accounts/password/reset/']
machine: must succeed: curl --cookie /tmp/cookies.txt --cookie-jar /tmp/cookies.txt --fail --header 'Origin: http://localhost:8080' --show-error --silent http://localhost:8080
machine # [  201.564197] gunicorn[1391]: [2024-06-19 10:17:23 +0200] [1391] [ERROR] Error handling request /
machine # curl: (22) The requested URL returned error: 500
machine # [  201.568333] gunicorn[1391]: Traceback (most recent call last):
machine # [  201.568799] gunicorn[1391]:   File "/nix/store/7abksi7h0b8nwza1574fmfg0fmb4jcf0-python3.11-gunicorn-21.2.0/lib/python3.11/site-packages/gunicorn/workers/sync.py", line 135, in handle
machine # [  201.569534] gunicorn[1391]:     self.handle_request(listener, req, client, addr)
machine # [  201.569923] gunicorn[1391]:   File "/nix/store/7abksi7h0b8nwza1574fmfg0fmb4jcf0-python3.11-gunicorn-21.2.0/lib/python3.11/site-packages/gunicorn/workers/sync.py", line 168, in handle_request
machine # [  201.571401] gunicorn[1391]:     resp, environ = wsgi.create(req, client, addr,
machine # [  201.571816] gunicorn[1391]:                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine # [  201.573417] gunicorn[1391]:   File "/nix/store/7abksi7h0b8nwza1574fmfg0fmb4jcf0-python3.11-gunicorn-21.2.0/lib/python3.11/site-packages/gunicorn/http/wsgi.py", line 183, in create
machine # [  201.574003] gunicorn[1391]:     path_info = path_info.split(script_name, 1)[1]
machine # [  201.574464] gunicorn[1391]:                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^
machine # [  201.574817] gunicorn[1391]: IndexError: list index out of range
```
Looking at this closer, there's more issues (the link is still broken). On my local network, calling the service in the same way as the test sets a "sessionid" cookie, but in the test it only sets "csrftoken". So any subsequent `curl` command just redirects to the login page. I've added an assertion that there's no login form on the page after logging in, and that's failing..
