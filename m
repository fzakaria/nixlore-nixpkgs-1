From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyportal: init at 0.5.31+73
Date: Sat, 12 Jul 2025 04:36:01 +0000
Message-ID: <422504.rc2202313525@nixpkgs.nixlore.dev>
In-Reply-To: <422504.patch.fb337a43215c@nixpkgs.nixlore.dev>
References: <422504@nixpkgs.nixlore.dev> <422504.patch.fb337a43215c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422504#discussion_r2202313525
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyportal/package.nix b/pkgs/by-name/an/anyportal/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +          nativeBuildInputs = [ yq ];
> +          inherit (anyportal) src;
> +        }
> +        ''
> +          cat $src/pubspec.lock | yq > $out
> +        '';
> +    updateScript = _experimental-update-script-combinators.sequence [
> +      (gitUpdater { rev-prefix = "v"; })

Any reason why we can't use nix-update-script?
