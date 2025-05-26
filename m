From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octoprint: Incorrect Python Packages
Date: Mon, 26 May 2025 13:38:55 +0000
Message-ID: <411115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411115
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I was not able to open the `Reverse Proxy Test` page anymore and got errors regarding `AttributeError: 'ReverseProxyInfo' object has no attribute 'model_dump'`. As this data issue did not seem to be related to the packaging in nixpkgs at first, I opened a new issue on OctoPrint itself: https://github.com/OctoPrint/OctoPrint/issues/5161 (which indeed had a bug). However, some python packages are also outdated, throwing errors in the process.

I was able to resolve this issue by changing `pydantic_1` to `pydantic` in https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/oc/octoprint/package.nix#L135. However, I am not sure if other packages are also outdated or missing. Maybe, the `updateScript` could be modified to resolve these python packages automatically from source?

### Steps to reproduce

1. Install OctoPrint with `services.octoprint.enable = true;`
2. Open `http://localhost:5000/reverse_proxy_test/`


### Expected behaviour

More information regarding the reverse proxy status should be shown

### Screenshots

![Image](https://github.com/user-attachments/assets/1a823013-9fb4-4eb4-9b49-d84831c542e2)

### Relevant log output

```console
octoprint[68962]: 2025-05-26 15:36:19,039 - octoprint - ERROR - Exception on /reverse_proxy_test/ [GET]
octoprint[68962]: Traceback (most recent call last):
octoprint[68962]:   File "/nix/store/b0a3xk8ah4czja5zi5qvj3n5y77x7vwz-python3-3.12.10-env/lib/python3.12/site-packages/flask/app.py", line 1511, in wsgi_app
octoprint[68962]:     response = self.full_dispatch_request()
octoprint[68962]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
octoprint[68962]:   File "/nix/store/b0a3xk8ah4czja5zi5qvj3n5y77x7vwz-python3-3.12.10-env/lib/python3.12/site-packages/flask/app.py", line 919, in full_dispatch_request
octoprint[68962]:     rv = self.handle_user_exception(e)
octoprint[68962]:          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
octoprint[68962]:   File "/nix/store/b0a3xk8ah4czja5zi5qvj3n5y77x7vwz-python3-3.12.10-env/lib/python3.12/site-packages/flask/app.py", line 917, in full_dispatch_request
octoprint[68962]:     rv = self.dispatch_request()
octoprint[68962]:          ^^^^^^^^^^^^^^^^^^^^^^^
octoprint[68962]:   File "/nix/store/b0a3xk8ah4czja5zi5qvj3n5y77x7vwz-python3-3.12.10-env/lib/python3.12/site-packages/flask/app.py", line 902, in dispatch_request
octoprint[68962]:     return self.ensure_sync(self.view_functions[rule.endpoint])(**view_args)  # type: ignore[no-any-return]
octoprint[68962]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
octoprint[68962]:   File "/nix/store/b0a3xk8ah4czja5zi5qvj3n5y77x7vwz-python3-3.12.10-env/lib/python3.12/site-packages/octoprint/server/views.py", line 456, in reverse_proxy_test
octoprint[68962]:     kwargs = get_reverse_proxy_info().model_dump()
octoprint[68962]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
octoprint[68962]: AttributeError: 'ReverseProxyInfo' object has no attribute 'model_dump'
octoprint[68962]: 2025-05-26 15:36:19,043 - tornado.access - ERROR - 500 GET /reverse_proxy_test/ (127.0.0.1) 4.55ms
```

### Additional context

_No response_

### System metadata

```bash
~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802491.7c43f080a7f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware, nixos-unstable, sops-nix"`
 - nixpkgs: `/nix/store/d0gkkdlqbd27j94malk85bqi1qircfia-nixos-25.05/nixos`
```

### Notify maintainers

@abbradar @WhittlesJr @gador 

---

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
GitHub: https://github.com/NixOS/nixpkgs/issues/411115
