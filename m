From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Syncthing: implemented folder type
Date: Mon, 01 Jul 2024 02:10:46 +0000
Message-ID: <308832.rc1660376530@nixpkgs.nixlore.dev>
In-Reply-To: <308832.patch.8d5c5bfbcd9f@nixpkgs.nixlore.dev>
References: <308832@nixpkgs.nixlore.dev> <308832.patch.8d5c5bfbcd9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308832#discussion_r1660376530
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -368,6 +368,15 @@ in {
>                      '';
>                    };
>  
> +                  type = mkOption {
> +                    type = enum [ "sendreceive" "sendonly" "receiveonly" "receiveencrypted" ];

Following the pattern from the rest of this file, I wonder if you need to reference enum like so in order for the tests to pass?

```suggestion
                    type = types.enum [ "sendreceive" "sendonly" "receiveonly" "receiveencrypted" ];
```
