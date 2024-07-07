From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Sun, 07 Jul 2024 23:28:19 +0000
Message-ID: <288691.rc1667789743@nixpkgs.nixlore.dev>
In-Reply-To: <288691.rc1666445253@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev> <288691.rc1666445253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#discussion_r1667789743
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
> @@ -0,0 +1,135 @@
> [...]
> +  # debugging
> +  showLibs = pkg: old: { preCheck = "echo $CHEZSCHEMELIBDIRS"; };
> +  runTests = pkgs: old: { doCheck = true; };
> +  brokenOnAarch64Darwin = pkgs: old: { broken = stdenv.isDarwin && stdenv.isAarch64; };
> +  brokenOnx86_64Darwin = pkgs: old: { broken = stdenv.isDarwin && stdenv.isx86_64; };
> +in
> +{
> +  chez-srfi = joinOverrides [

I marked it as broken on Aarch64 as a whole, then
