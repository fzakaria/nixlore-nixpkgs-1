From: "amyipdev" <amyipdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curlFull,curlHTTP3: unable to make HTTP3 requests, "installed libcurl version doesn't support this"
Date: Wed, 26 Jun 2024 18:13:51 +0000
Message-ID: <322711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322711
X-GitHub-Login: amyipdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
HTTP3 support in curl appears to have regressed, and it is not possible to make HTTP3 requests on a standard curlFull or curlHTTP3 installation. It fails with:

```console
curl -vk --http3 https://127.0.0.1:4433
curl: option --http3: the installed libcurl version doesn't support this
curl: try 'curl --help' for more information
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `curlFull` or `curlHTTP3`
2. Run `curl --http3 https://some.http3.site/` (in my case, it was `curl -vk --http3 https://localhost:4433/`)
3. Observe failure

### Expected behavior
An HTTP3 request should be dispatched to the intended target.

### Screenshots
*All content that would be in screenshots was posted directly.*

### Additional context
I tried installing nghttp3 and ngtcp2 manually alongside curlFull and curlHTTP3, to no avail.

### Notify maintainers

@lovek323 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.5, NixOS, 24.11 (Vicuna), 24.11pre641786.d603719ec6e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322711
