From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Thu, 27 Jun 2024 12:14:39 +0000
Message-ID: <318552.rc1657030798@nixpkgs.nixlore.dev>
In-Reply-To: <318552@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1657030798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/3.x.nix b/pkgs/by-name/do/doomsday-engine/3.x.nix
> @@ -0,0 +1,67 @@
> [...]
> +      # Doomsday Engine 3.x currently depends on some *really* old deps...
> +      # They have to be symlinked to the right path, too...
> +      vendoredDeps = symlinkJoin {
> +        name = "doomsday-vendored-deps";
> +        paths = [
> +          (glbinding.overrideAttrs (final: prev: {
> +            version = "2.1.4";
> +            src = fetchFromGitHub {

fethFromGitHub can be overriden
