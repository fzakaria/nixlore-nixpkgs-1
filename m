From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: searxng: fails during search query after httpx update
Date: Sat, 08 Feb 2025 12:45:51 +0000
Message-ID: <380351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380351
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When executing a search with searx-ng the search fails and prints an error to the logs

### Steps to reproduce

1. Enable searxng module: [services.searx.enable](https://search.nixos.org/options?channel=unstable&size=50&sort=relevance&type=packages&query=searx)
2. Run query
3. Search results in error as all engines report an unexpected crash

### Expected behaviour

Search is successful

### Screenshots

![Image](https://github.com/user-attachments/assets/ca7db6df-710a-4e1e-9d14-c4f71c7853b7)

### Relevant log output

```console
Feb 08 13:36:21 odin searxng-run[2542]: 2025-02-08 13:36:21,683 ERROR:searx.engines.startpage: exception : create_ssl_context() takes from 0 to 3 positional arguments but 4 were given
Feb 08 13:36:21 odin searxng-run[2542]: Traceback (most recent call last):
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/search/processors/online.py", line 160, in search
Feb 08 13:36:21 odin searxng-run[2542]:     search_results = self._search_basic(query, params)
Feb 08 13:36:21 odin searxng-run[2542]:                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/search/processors/online.py", line 137, in _search_basic
Feb 08 13:36:21 odin searxng-run[2542]:     self.engine.request(query, params)
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/engines/startpage.py", line 254, in request
Feb 08 13:36:21 odin searxng-run[2542]:     return _request_cat_web(query, params)
Feb 08 13:36:21 odin searxng-run[2542]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/engines/startpage.py", line 270, in _request_cat_web
Feb 08 13:36:21 odin searxng-run[2542]:     'sc': get_sc_code(params['searxng_locale'], params),  # hint: this func needs HTTP headers,
Feb 08 13:36:21 odin searxng-run[2542]:           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/engines/startpage.py", line 214, in get_sc_code
Feb 08 13:36:21 odin searxng-run[2542]:     resp = get(get_sc_url, headers=headers)
Feb 08 13:36:21 odin searxng-run[2542]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/network/__init__.py", line 164, in get
Feb 08 13:36:21 odin searxng-run[2542]:     return request('get', url, **kwargs)
Feb 08 13:36:21 odin searxng-run[2542]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/network/__init__.py", line 95, in request
Feb 08 13:36:21 odin searxng-run[2542]:     return future.result(timeout)
Feb 08 13:36:21 odin searxng-run[2542]:            ^^^^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/lib/python3.12/concurrent/futures/_base.py", line 456, in result
Feb 08 13:36:21 odin searxng-run[2542]:     return self.__get_result()
Feb 08 13:36:21 odin searxng-run[2542]:            ^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/lib/python3.12/concurrent/futures/_base.py", line 401, in __get_result
Feb 08 13:36:21 odin searxng-run[2542]:     raise self._exception
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/network/network.py", line 291, in request
Feb 08 13:36:21 odin searxng-run[2542]:     return await self.call_client(False, method, url, **kwargs)
Feb 08 13:36:21 odin searxng-run[2542]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/network/network.py", line 267, in call_client
Feb 08 13:36:21 odin searxng-run[2542]:     client = await self.get_client(**kwargs_clients)
Feb 08 13:36:21 odin searxng-run[2542]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/network/network.py", line 188, in get_client
Feb 08 13:36:21 odin searxng-run[2542]:     client = new_client(
Feb 08 13:36:21 odin searxng-run[2542]:              ^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/network/client.py", line 187, in new_client
Feb 08 13:36:21 odin searxng-run[2542]:     transport = get_transport(verify, enable_http2, local_address, None, limit, retries)
Feb 08 13:36:21 odin searxng-run[2542]:                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/network/client.py", line 141, in get_transport
Feb 08 13:36:21 odin searxng-run[2542]:     verify = get_sslcontexts(None, None, verify, True, http2) if verify is True else verify
Feb 08 13:36:21 odin searxng-run[2542]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]:   File "/nix/store/mnfd8ic3pcv83ax0zzqqnfc8bwbharxh-searxng-0-unstable-2025-01-10/lib/python3.12/site-packages/searx/network/client.py", line 53, in get_sslcontexts
Feb 08 13:36:21 odin searxng-run[2542]:     SSLCONTEXTS[key] = httpx.create_ssl_context(cert, verify, trust_env, http2)
Feb 08 13:36:21 odin searxng-run[2542]:                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 08 13:36:21 odin searxng-run[2542]: TypeError: create_ssl_context() takes from 0 to 3 positional arguments but 4 were given
```

### Additional context

I think it was caused by the recent update of httpx in https://github.com/NixOS/nixpkgs/commit/14ec122efe642e29ead46f9d01f0f222b1336971.

There seems to have been a breaking change in the SSL handling.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.git.dea7f72d7694`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"agenix, nixos"`
 - channels(pascal): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers


---

@SuperSandro2000 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/380351
