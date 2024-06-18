From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: Add settings to comply with RFC42
Date: Tue, 18 Jun 2024 21:32:58 +0000
Message-ID: <316111.rc1645095956@nixpkgs.nixlore.dev>
In-Reply-To: <316111.patch.58cb4b15ef92@nixpkgs.nixlore.dev>
References: <316111@nixpkgs.nixlore.dev> <316111.patch.58cb4b15ef92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316111#discussion_r1645095956
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -71,22 +149,27 @@ in
> [...]
> -        default = [];
> -        example = [ "ssh-ed25519" "ssh-rsa" ];
> -        description = ''
> -          Specifies the host key algorithms that the client wants to use in order of preference.
> -        '';
> +      matchSettings = lib.mkOption {
> +        type = lib.types.attrsOf settingsNameValueType;
> +        description = "Restricts declarations to be used only when the conditions are satisifed.";

is this something we came up our self or is there some upstream documentation we can reference here?
