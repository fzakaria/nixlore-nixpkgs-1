From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xray: pass the settings file with systemd loadCredential
Date: Mon, 13 Jan 2025 19:48:47 +0000
Message-ID: <368763.rc1913727802@nixpkgs.nixlore.dev>
In-Reply-To: <368763.patch.167d6634f8a4@nixpkgs.nixlore.dev>
References: <368763@nixpkgs.nixlore.dev> <368763.patch.167d6634f8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368763#discussion_r1913727802
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -80,9 +80,12 @@ with lib;
>        description = "xray Daemon";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> +      script = ''
> +        exec "${cfg.package}/bin/xray" -config "${CREDENTIALS_DIRECTORY}/config.json"

Your code is invalid, since `${CRE...}` is not the same as `$CRE...`
The right code is:
`exec "${cfg.package}/bin/xray" -config "$CREDENTIALS_DIRECTORY/config.json"`
