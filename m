From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: authentik: ldap outpost fails with "type object 'Scope' has no attribute 'get_isolation_scope'"
Date: Thu, 16 Jan 2025 17:02:02 +0000
Message-ID: <374344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374344
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Updating authentik to 2024.12.1 breaks LDAP outpost

### Steps to reproduce

enable LDAP outpost and try to use it

### Expected behaviour

LDAP outpost works

### Screenshots

_No response_

### Relevant log output
```console
{"event": "Internal Server Error: /api/v3/flows/executor/ldap-auth-flow/", "exception": [{"exc_type": "AttributeError", "exc_value": "type object 'Scope' has no attribute 'get_isolation_scope'", "frames": [{"filename": "/nix/store/xz3nh4awpmph97pldga7wdg508gfjb80-python3-3.12.8-env/lib/python3.12/site-packages/django/core/handlers/exception.py", "lineno": 55, "locals": {"exc": "AttributeError(\"type object 'Scope' has no attribute 'get_isolation_scope'\")", "get_response": "<authentik.root.middleware.ClientIPMiddleware object at 0x7fcdc45fbdd0>", "request": "\"<ASGIRequest: GET '/api/v3/flows/executor/ldap-auth-flow/?query=goauthentik.io%2\"+28"}, "name": "inner"}, {"filename": "/nix/store/xz3nh4awpmph97pldga7wdg508gfjb80-python3-3.12.8-env/lib/python3.12/site-packages/authentik/root/middleware.py", "lineno": 274, "locals": {"request": "\"<ASGIRequest: GET '/api/v3/flows/executor/ldap-auth-flow/?query=goauthentik.io%2\"+28", "self": "<authentik.root.middleware.ClientIPMiddleware object at 0x7fcdc45fbdd0>"}, "name": "__call__"}, {"filename": "/nix/store/xz3nh4awpmph97pldga7wdg508gfjb80-python3-3.12.8-env/lib/python3.12/site-packages/authentik/root/middleware.py", "lineno": 271, "locals": {"request": "\"<ASGIRequest: GET '/api/v3/flows/executor/ldap-auth-flow/?query=goauthentik.io%2\"+28", "self": "<authentik.root.middleware.ClientIPMiddleware object at 0x7fcdc45fbdd0>"}, "name": "set_ip"}, {"filename": "/nix/store/xz3nh4awpmph97pldga7wdg508gfjb80-python3-3.12.8-env/lib/python3.12/site-packages/authentik/root/middleware.py", "lineno": 249, "locals": {"request": "\"<ASGIRequest: GET '/api/v3/flows/executor/ldap-auth-flow/?query=goauthentik.io%2\"+28", "self": "<authentik.root.middleware.ClientIPMiddleware object at 0x7fcdc45fbdd0>"}, "name": "_get_client_ip"}, {"filename": "/nix/store/xz3nh4awpmph97pldga7wdg508gfjb80-python3-3.12.8-env/lib/python3.12/site-packages/authentik/root/middleware.py", "lineno": 233, "locals": {"delegated_ip": "'________'", "request": "\"<ASGIRequest: GET '/api/v3/flows/executor/ldap-auth-flow/?query=goauthentik.io%2\"+28", "self": "<authentik.root.middleware.ClientIPMiddleware object at 0x7fcdc45fbdd0>", "token": "<Token: _________>", "user": "<User:________>"}, "name": "_get_outpost_override_ip"}], "is_cause": false, "syntax_error": null}], "level": "error", "logger": "django.request", "timestamp": 1737044517.5116277}
```
### Additional context

Seems like https://github.com/goauthentik/authentik/commit/51bf45e0a7848acf3a5f4d2fed0282489b8927c4 switched over to sentry-sdk v2.*

Overriding `sentry-sdk` with `sentry-sdk_2` resolved the issue for me https://github.com/NixOS/nixpkgs/blob/76792578741f30411be306105879bcddb0f9db33/pkgs/by-name/au/authentik/package.nix#L278

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 25.05 (Warbler), 25.05.20250104.8f3e1f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`

### Notify maintainers

---
@jvanbruegge @risson
**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374344
