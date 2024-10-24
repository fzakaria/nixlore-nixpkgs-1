From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: fix x64 darwin
Date: Thu, 24 Oct 2024 23:58:05 +0000
Message-ID: <351004.rc1815824157@nixpkgs.nixlore.dev>
In-Reply-To: <351004.rc1815822169@nixpkgs.nixlore.dev>
References: <351004@nixpkgs.nixlore.dev> <351004.rc1815822169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351004#discussion_r1815824157
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -165,6 +162,11 @@ stdenv.mkDerivation (finalAttrs: {
>      # Required for GSettings schemas at runtime.
>      # Will be picked up by wrapGAppsHook4.
>      gsettings-desktop-schemas
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    (darwinMinVersionHook "15.0")

Uh, whoops. Do you mind opening a PR to fix? Otherwise I’ll get to it tomorrow.

(Finally an aggressive macOS version support policy!)
