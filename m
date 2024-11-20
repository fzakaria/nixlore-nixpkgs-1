From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: gzip filter failed to use preallocated memory: 350336 of 336176
Date: Wed, 20 Nov 2024 10:00:17 +0000
Message-ID: <357522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357522
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Since NixOS 24.11, nginx (mainline / 1.27.2) with gzip enabled logs many of these:

```
gzip filter failed to use preallocated memory: 350336 of 336176 while sending to client
```

The numbers are consistent. [The formula nginx uses](https://github.com/nginx/nginx/blob/release-1.27.2/src/http/modules/ngx_http_gzip_filter_module.c#L528-L530) to determine the allocation appears to be insufficient for zlib-ng 2.2.0. See zlib-ng [release notes](https://github.com/zlib-ng/zlib-ng/releases/tag/2.2.0) and [PORTING.md](https://github.com/zlib-ng/zlib-ng/blob/2.2.0/PORTING.md?plain=1#L23). There is also an [upstream nginx issue](https://github.com/nginx/nginx/issues/263).

I'm not sure if the patch listed in the upstream issue, from https://github.com/zlib-ng/patches/tree/master/nginx, is something we would want. Or maybe just the portion that adjusts the allocation formula.

EDIT: Applying just this hunk appears to fix the issue for me:
https://github.com/zlib-ng/patches/blob/5a036c0a00120c75ee573b27f4f44ade80d82ff2/nginx/1.26.2-zlib-ng.patch#L125-L157

This hunk applies cleanly to both current stable and mainline in NixOS 24.11.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable nginx with gzip compression, for example via `services.nginx.recommendedGzipSettings = true`
2. Request a resource with `Accept-Encoding: gzip`. (The resource must be larger than `gzip_min_length`, which is 256 with NixOS recommended settings.)

## Expected behavior

No error logged.

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241116.057f63b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - nixpkgs: `/nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`
```

## Notify maintainers

nginx maintainers: @fpletz @RaitoBezarius @dasJ @Conni2461 @helsinki-Jo @ulrikstrid 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357522
