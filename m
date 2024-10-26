From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-agent: init at 0.18.0
Date: Sat, 26 Oct 2024 14:21:56 +0000
Message-ID: <351321.rc1817860056@nixpkgs.nixlore.dev>
In-Reply-To: <351321.rc1817718580@nixpkgs.nixlore.dev>
References: <351321@nixpkgs.nixlore.dev> <351321.rc1817718580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351321#discussion_r1817860056
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-agent/package.nix b/pkgs/by-name/ta/tabby-agent/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  nodejs,
> +  pnpm,
> +  wrapGAppsHook3,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

buildNodePackage doesn't work with pnpm lockfiles so we use mkDerivation and the existing hooks won't work with this monorepo that I could tell.
