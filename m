From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kikit: 1.7.1 -> 1.7.2, python3.pkgs.pcbnewtransition: 0.5.0 -> 0.5.2: Fix kikit build
Date: Sun, 06 Apr 2025 19:57:59 +0000
Message-ID: <395213.rc2030248968@nixpkgs.nixlore.dev>
In-Reply-To: <395213.patch.24d4c5322f11@nixpkgs.nixlore.dev>
References: <395213@nixpkgs.nixlore.dev> <395213.patch.24d4c5322f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395213#discussion_r2030248968
X-GitHub-Login: vcunat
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

This doesn't touch the hash-changing file.  While it might be stable from now on, we're likely to hit the same on future update as well.  Adding such a `versioneer.py` wouldn't even need to be done during fetch, but the deletion (or replacement) needs to be.
