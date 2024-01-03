From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 03 Jan 2024 13:27:03 +0000
Message-ID: <278454.rc1440451920@nixpkgs.nixlore.dev>
In-Reply-To: <278454.r1801983666@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.r1801983666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1440451920
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/mealie/default.nix b/pkgs/servers/web-apps/mealie/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +in python310Packages.buildPythonPackage rec {
> +  pname = "mealie";
> +  inherit version src;
> +  format = "pyproject";
> +
> +  makeWrapperArgs = [
> +    "--set STATIC_FILES ${frontend}"

If it's already here, no need for it in the systemd service.
