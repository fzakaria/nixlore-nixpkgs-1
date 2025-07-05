From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Sat, 05 Jul 2025 07:46:02 +0000
Message-ID: <412029.rc2186926983@nixpkgs.nixlore.dev>
In-Reply-To: <412029.patch.e41739278171@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev> <412029.patch.e41739278171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2186926983
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -988,4 +990,172 @@ optionalAttrs allowAliases aliases
> [...]
> +          runCommand name
> +            {
> +              nativeBuildInputs = [ jsonkdl ];
> +              value = builtins.toJSON value;
> +              passAsFile = [ "value" ];
> +            }
> +            ''
> +              jsonkdl --kdl-v${builtins.toString version} "$valuePath" "$out"

maybe we should also verify the version before passing to the derivation? accidentally passing like, `version = "KDL v2.0.0"` or something, would act very weirdly

`assert version == 1 || version == 2;` near the top should do the trick
