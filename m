From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.zigbee2mqtt-networkmap: unstable-2023-12-16 -> 0.9.0
Date: Tue, 07 May 2024 23:04:12 +0000
Message-ID: <309719.rc1593194768@nixpkgs.nixlore.dev>
In-Reply-To: <309719.patch.c5f4f7823940@nixpkgs.nixlore.dev>
References: <309719@nixpkgs.nixlore.dev> <309719.patch.c5f4f7823940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309719#discussion_r1593194768
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/default.nix
> @@ -49,8 +50,10 @@ mkYarnPackage rec {
>    doDist = false;
>  
>    passthru.entrypoint = "zigbee2mqtt-networkmap.js";
> +  passthru.updateScript = ./update.sh;
>  
>    meta = with lib; {
> +    changelog = "https://github.com/azuwis/zigbee2mqtt-networkmap/releases/tag/v{version}";

```suggestion
    changelog = "https://github.com/azuwis/zigbee2mqtt-networkmap/releases/tag/v${version}";
```
