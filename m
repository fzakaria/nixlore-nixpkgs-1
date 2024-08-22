From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray: add loadCredential option
Date: Thu, 22 Aug 2024 12:09:24 +0000
Message-ID: <329507.rc1726934716@nixpkgs.nixlore.dev>
In-Reply-To: <329507.patch.5b0d08b8a242@nixpkgs.nixlore.dev>
References: <329507@nixpkgs.nixlore.dev> <329507.patch.5b0d08b8a242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329507#discussion_r1726934716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -19,13 +19,14 @@ with lib;
> [...]
>        settingsFile = mkOption {
> -        type = types.nullOr types.path;
> +        type = with types; nullOr (either path (strMatching "^\\$\\{CREDENTIALS_DIRECTORY}/.+"));
>          default = null;
>          example = "/etc/xray/config.json";
>          description = ''
> -          The absolute path to the configuration file.
> +          The absolute path to the configuration file or path via $\{CREDENTIALS_DIRECTORY}.

I don't understand this.
