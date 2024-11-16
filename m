From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: add patches to fix parallel-os test
Date: Sat, 16 Nov 2024 12:53:10 +0000
Message-ID: <356257.rc1844972438@nixpkgs.nixlore.dev>
In-Reply-To: <356257.rc1844426175@nixpkgs.nixlore.dev>
References: <356257@nixpkgs.nixlore.dev> <356257.rc1844426175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356257#discussion_r1844972438
X-GitHub-Login: niklaskorz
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
> +      url = "https://github.com/nodejs/node/pull/55863/commits/f60cc5871b3950a078356dbd30cb16ba64890916.patch?full_index=1";

> It seems like Zed is almost the only thing using this. Do they really require a non‐LTS Node? It seems better to pin it to Node 22 if possible.

No, we don't. I also originally requested in the PR introducing nodejs to Zed to use an LTS version of Node instead. So yes, Zed should just use `nodejs` or `nodejs_22`. Zed itself only requires Nodejs 18+.
