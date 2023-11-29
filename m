From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 19:23:29 +0000
Message-ID: <267983.rc1409767064@nixpkgs.nixlore.dev>
In-Reply-To: <267983.rc1409633213@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.rc1409633213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409767064
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -142,16 +142,23 @@ in
> [...]
> +        script = ''
> +          if [ ! -e ${keysPath} ]
> +          then
> +            mkdir --mode=700 -p ${builtins.dirOf keysPath}
> +            ${binYggdrasil} -genconf -json \
> +              | ${pkgs.jq}/bin/jq \
> +                  'to_entries|map(select(.key|endswith("Key")))|from_entries' \
> +              > ${keysPath}

Probably
