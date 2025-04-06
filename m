From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kikit: 1.7.1 -> 1.7.2, python3.pkgs.pcbnewtransition: 0.5.0 -> 0.5.2: Fix kikit build
Date: Sun, 06 Apr 2025 20:37:47 +0000
Message-ID: <395213.rc2030264136@nixpkgs.nixlore.dev>
In-Reply-To: <395213.rc2030248968@nixpkgs.nixlore.dev>
References: <395213@nixpkgs.nixlore.dev> <395213.rc2030248968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395213#discussion_r2030264136
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
> @@ -35,9 +35,38 @@ buildPythonApplication rec {
> [...]
> +                def get_cmdclass(*args):
> +                  return {}
> +              '';
> +          };
> +      in
> +      ''
> +        cp ${patchedVersioneer} $out/versioneer.py
> +      '';

Oops, you're totally right. I've just forced-pushed a v2 of things. PTAL.
