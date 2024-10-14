From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Mon, 14 Oct 2024 09:43:46 +0000
Message-ID: <348149.rc1799095070@nixpkgs.nixlore.dev>
In-Reply-To: <348149.patch.1d1c704b2eec@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.patch.1d1c704b2eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1799095070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zap-chip/package.nix b/pkgs/by-name/za/zap-chip/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +        hash = version;
> +        timestamp = 1;
> +        date = version;
> +        zapVersion = version;
> +      };
> +    in
> +    ''
> +      cp ${builtins.toFile "zapversion.json" (builtins.toJSON versionJson)} .version.json

```suggestion
      cp ${pkgs.writers.writeJSON "zapversion.json" versionJson} .version.json
```
