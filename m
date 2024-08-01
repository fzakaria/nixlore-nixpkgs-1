From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 20:06:11 +0000
Message-ID: <331355.rc1700780524@nixpkgs.nixlore.dev>
In-Reply-To: <331355.patch.07db828f9643@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.patch.07db828f9643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1700780524
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -1,26 +1,21 @@
> [...]
> +  fetchFromGitHub,
> +  fontconfig,
> +  libICE,
> +  libSM,
> +  libX11,
> +  nexusmods-app,
> +  runCommand,
> +  pname ? "nexusmods-app",

Why would I want to optionally change the package name to an arbitrary string, when in reality there's only two useful package names? I'm pretty sure the original pattern of using `enableUnfree` (or something like it) is how it's done elsewhere. Having to override `_7zz` is much more technically difficult than setting `enableUnfree = true`. And finally, `enableUnfree` means we can easily add more optional unfree components if necessary without changing the function signature.
