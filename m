From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mqtt-explorer: init at 0.4.0-beta.6
Date: Fri, 28 Jun 2024 21:43:53 +0000
Message-ID: <323143.rc1659358655@nixpkgs.nixlore.dev>
In-Reply-To: <323143.rc1659356006@nixpkgs.nixlore.dev>
References: <323143@nixpkgs.nixlore.dev> <323143.rc1659356006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323143#discussion_r1659358655
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/MQTT-Explorer/package.nix b/pkgs/by-name/mq/MQTT-Explorer/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +        --inherit-argv0
> +    ''}
> +
> +    ${lib.optionalString stdenv.isDarwin ''
> +      mkdir -p $out/{Applications,bin}
> +      mv build/mac*/MQTT-Explorer.App $out/Applications
> +
> +      makeWrapper $out/Applications/MQTT-Explorer.app/Contents/MacOS/MQTT-Explorer \

```sh
$ tree result/Applications/MQTT\ Explorer.app/Contents/MacOS/
result/Applications/MQTT Explorer.app/Contents/MacOS/
└── MQTT Explorer

1 directory, 1 file
```
Yes, it works for me with this fix.
