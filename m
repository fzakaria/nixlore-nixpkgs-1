From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable update scripts for several packages
Date: Fri, 21 Feb 2025 04:06:06 +0000
Message-ID: <383830.rc1964801917@nixpkgs.nixlore.dev>
In-Reply-To: <383830.patch.6d3444f8140f@nixpkgs.nixlore.dev>
References: <383830@nixpkgs.nixlore.dev> <383830.patch.6d3444f8140f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383830#discussion_r1964801917
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -60,6 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
>      install -Dm644 util/50-flashprog.rules "$out/lib/udev/rules.d/50-flashprog.rules"
>    '';
>  
> +  passthru.updateScript = gitUpdater {

https://github.com/NixOS/nixpkgs/pull/383218

This first pass is removing gitUpdater without arguments. But it seems that the proposal is to also replace ones that take parameters. It might be something worth considering?
