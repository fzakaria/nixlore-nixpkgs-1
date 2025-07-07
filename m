From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Mon, 07 Jul 2025 14:54:08 +0000
Message-ID: <402198.rc2190330914@nixpkgs.nixlore.dev>
In-Reply-To: <402198.patch.653ed6376f5b@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.patch.653ed6376f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2190330914
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/cc.nix b/pkgs/development/compilers/zig/cc.nix
> @@ -12,7 +12,8 @@ let
>  in
>  runCommand "zig-cc-${zig.version}"
>    {
> -    pname = "zig-cc";
> +    # Use clang so that meta.mainProgram is set right.
> +    pname = "${targetPrefix}clang";

That looks very strange. Why not set meta.mainProgam?
