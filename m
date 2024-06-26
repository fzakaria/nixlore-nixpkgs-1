From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.3
Date: Wed, 26 Jun 2024 17:21:05 +0000
Message-ID: <319501.rc1655263340@nixpkgs.nixlore.dev>
In-Reply-To: <319501.patch.085709a41c5c@nixpkgs.nixlore.dev>
References: <319501@nixpkgs.nixlore.dev> <319501.patch.085709a41c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319501#discussion_r1655263340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "server-v${version}";
> +    hash = "sha256-rHiH42WpKR1nZjsW+Q4pit1aLbNIKxpYSy7sjPS0WGc=";
> +    fetchSubmodules = true;
> +  };
> +
> +  sourceRoot = "${src.name}/packages/server";
> +
> +  npmDeps = importNpmLock {

I think this is causing IFD. Please see https://github.com/NixOS/nixpkgs/blob/ebc8e4d6d449f84364fa8399f9478fc924ec359b/doc/languages-frameworks/javascript.section.md#tool-specific-instructions-javascript-tool-specific
