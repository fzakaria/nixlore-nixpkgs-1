From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SearXNG service: environmentFile is not effective for uWSGI vassal
Date: Fri, 01 Mar 2024 20:47:34 +0000
Message-ID: <292652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292652
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When SearXNG in set to run in uWSGI and specifying `services.searx.environmentFile`, the environment variables within that file are not set for the SearXNG uWSGI vassal, but only for the `searx-init` systemd service.

### Steps To Reproduce
1. Add this to system config: 
```Nix
services.searx = {
  enable = true;
  runInUwsgi = true;
  environmentFile = ./searxng.env;
};
```
2. Next to system config, create file `searxng.env`:
```
SEARXNG_SECRET="myverysecretsecret"
```
This [should have the same effect](https://github.com/searxng/searxng/blob/master/searx/settings.yml#L87) as specifying `services.searx.settings.server.secret_key = "myverysecretsecret"`.
3. Rebuild

### Expected behavior
The environment variables should be passed to the SearXNG process. In the example above, this would mean that SearXNG would be starting. However, since `SEARXNG_SECRET` has not been set, it does not, and the uWSGI logs show this error thrown by SearXNG:
```
ERROR:searx.webapp: server.secret_key is not changed. Please use something else instead of ultrasecretkey.
```

### Additional context
Since [I cannot specify the order of categories via `services.searx.settings`](https://github.com/NixOS/nixpkgs/issues/292648), I wanted to use `services.searx.settingsFile` instead, together with `services.searx.environmentFile`, to separate my secret into a git-crypt encrypted file. Apart from that, I feel like it would be cleaner to be able to utilize this feature that is already built-in to SearXNG (reading the secret from env) instead of the replacement suggested in the [`services.searx.settings` docs](https://search.nixos.org/options?channel=unstable&show=services.searx.settings&from=0&size=50&sort=relevance&type=packages&query=services.searx).

I feel like it should be possible to read the environment file and then feed that into `services.uwsgi.instance.vassals.searx.env` array. I'm not 100% sure if the syntax would be the same in all cases.

### Notify maintainers
@rnhmjoj @999eagle 

### Metadata
```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05.20240226.13aff9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292652
