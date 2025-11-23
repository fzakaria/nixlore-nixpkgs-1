From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks: add `package` option
Date: Sun, 23 Nov 2025 04:15:47 +0000
Message-ID: <407592.rc2553762660@nixpkgs.nixlore.dev>
In-Reply-To: <407592.patch.ea143853351c@nixpkgs.nixlore.dev>
References: <407592@nixpkgs.nixlore.dev> <407592.patch.ea143853351c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407592#discussion_r2553762660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shadowsocks.nix b/nixos/modules/services/networking/shadowsocks.nix
> @@ -179,7 +202,9 @@ in
>          ${optionalString (cfg.passwordFile != null) ''
>            cat ${configFile} | jq --arg password "$(cat "${cfg.passwordFile}")" '. + { password: $password }' > /tmp/shadowsocks.json
>          ''}
> -        exec ss-server -c ${if cfg.passwordFile != null then "/tmp/shadowsocks.json" else configFile}
> +        exec ${(executablesMap.${getName cfg.package}).server} -c ${
> +          if cfg.passwordFile != null then "/tmp/shadowsocks.json" else configFile

Please use lib.getExe here
