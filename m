From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Fri, 01 Dec 2023 00:07:41 +0000
Message-ID: <270727.rc1411440181@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408517098@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408517098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1411440181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -62,6 +62,21 @@ let
> [...]
> +    {
> +      nativeBuildInputs = with pkgs; [ black ruff mypy ];
> +      buildInputs = [ pkgs.python3 ];
> +    } ''
> +    install ${./build-composefs-dump.py} $out
> +    patchShebangs --host $out
> +
> +    black --check --diff $out

Please remove black. Sometimes on updates they change formatting which no one cares about when bumping black and is just useless work. Also it triggers a lot of rebuild for changes in black which are really unecessary.

see https://github.com/NixOS/nixpkgs/pull/179455/commits https://github.com/NixOS/nixpkgs/pull/189433/commits
