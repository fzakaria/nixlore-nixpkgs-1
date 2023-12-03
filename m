From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Sun, 03 Dec 2023 17:18:25 +0000
Message-ID: <271427.rc1413157897@nixpkgs.nixlore.dev>
In-Reply-To: <271427.patch.5905b7b40d2d@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.patch.5905b7b40d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1413157897
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-b62xkwJ09BQe/XRXZqnOr5JUpLjLIqYRETr/wTim/h4=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -m 0750 check_mk_agent $out/bin

```suggestion
    install -D -m 0750 check_mk_agent -t $out/bin/
```
