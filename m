From: "LiviaMedeiros" <LiviaMedeiros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: add patches to fix parallel-os test
Date: Wed, 20 Nov 2024 19:07:26 +0000
Message-ID: <356257.rc1850844728@nixpkgs.nixlore.dev>
In-Reply-To: <356257.patch.28bcb4477dfe@nixpkgs.nixlore.dev>
References: <356257@nixpkgs.nixlore.dev> <356257.patch.28bcb4477dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356257#discussion_r1850844728
X-GitHub-Login: LiviaMedeiros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
> @@ -53,5 +53,15 @@ buildNodejs {
> [...]
> +    # Fix for https://github.com/NixOS/nixpkgs/issues/355919
> +    # FIXME: remove after a minor point release
> +    (fetchpatch2 {
> +      url = "https://github.com/nodejs/node/commit/a094a8166cd772f89e92b5deef168e5e599fa815.patch?full_index=1";
> +      hash = "sha256-5FZfozYWRa1ZI/f+e+xpdn974Jg2DbiHbua13XUQP5E=";
> +    })
> +    (fetchpatch2 {
> +      url = "https://github.com/nodejs/node/commit/7f40deae6fee1534512ce25b25f9b89ec7e96aee.patch?full_index=1";

```suggestion
      url = "https://github.com/nodejs/node/commit/f270462c09ddfd770291a7c8a2cd204b2c63d730.patch?full_index=1";
```
https://github.com/nodejs/node/pull/55908 has landed in https://github.com/nodejs/node/commit/f270462c09ddfd770291a7c8a2cd204b2c63d730 which should be preferred over commit from PR.
