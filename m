From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: Add settings to comply with RFC42
Date: Mon, 24 Jun 2024 15:04:28 +0000
Message-ID: <316111.rc1651196369@nixpkgs.nixlore.dev>
In-Reply-To: <316111.rc1645109741@nixpkgs.nixlore.dev>
References: <316111@nixpkgs.nixlore.dev> <316111.rc1645109741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316111#discussion_r1651196369
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -71,22 +149,27 @@ in
> [...]
> -        type = lib.types.listOf lib.types.str;
> -        default = [];
> -        example = [ "ssh-ed25519" "ssh-rsa" ];
> -        description = ''
> -          Specifies the host key algorithms that the client wants to use in order of preference.
> -        '';
> +      matchSettings = lib.mkOption {
> +        type = lib.types.attrsOf settingsNameValueType;

It is, that's why `settingsNameValueType` has a `priority` option ;)
