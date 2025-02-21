From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable update scripts for several packages
Date: Fri, 21 Feb 2025 04:23:14 +0000
Message-ID: <383830.rc1964819005@nixpkgs.nixlore.dev>
In-Reply-To: <383830.rc1964801917@nixpkgs.nixlore.dev>
References: <383830@nixpkgs.nixlore.dev> <383830.rc1964801917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383830#discussion_r1964819005
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -60,6 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
>      install -Dm644 util/50-flashprog.rules "$out/lib/udev/rules.d/50-flashprog.rules"
>    '';
>  
> +  passthru.updateScript = gitUpdater {

As far as I can tell, gitUpdate and nix-update-script are two very different things. nix-update-script failed for me in various cases while gitUpdate does the job perfectly fine.
