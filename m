From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 4.2.3 -> 4.3.0
Date: Sat, 30 Nov 2024 13:18:23 +0000
Message-ID: <358085.rc1864251862@nixpkgs.nixlore.dev>
In-Reply-To: <358085.rc1855259876@nixpkgs.nixlore.dev>
References: <358085@nixpkgs.nixlore.dev> <358085.rc1855259876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358085#discussion_r1864251862
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -108,13 +112,13 @@ in
> [...]
>    srcs = [
>      (fetchzip {
>        name = "source";
>        url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
> -      hash = "sha256-58wgduTHGfuYohaPjNuAnLFrpXOosEYOk5gJvbxTlQk=";
> +      hash = "sha256-eB67wn5TXiB1+yS3ZF40uzliO/jcm55anffdJT++O24=";
>      })
>      (fetchgit {

Fixed-output derivations (which most fetchers produce) are identified only by their hash. So if an output with that hash exists in the local store or a cache, that will be used regardless of the other args to the fetcher. I.e., could change it to `url = "https://blender.invalid";` and it would work just fine. Can validate like with rebuilding any other drv: `nix-build -A blender.srcs --check` or `nix build .#blender.srcs --rebuild`.

There are pros and cons to this. One big con is what you see here: it’s not obvious when the fixed output hash is mismatched to the input args. The pro comes from this: that their not linked, so switching to a different url etc. that produces the same output does not result in any change (or rebuilds).
