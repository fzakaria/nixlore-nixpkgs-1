From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Thu, 15 Aug 2024 08:16:49 +0000
Message-ID: <332501.rc1718107368@nixpkgs.nixlore.dev>
In-Reply-To: <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1718107368
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D $src $out/bin/sysdig-cli-scanner

I think being a bit more specific here could be helpful:
```suggestion
    install -Dm755 -T $src $out/bin/sysdig-cli-scanner
```
