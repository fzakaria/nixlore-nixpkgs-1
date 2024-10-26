From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rling: init at unstable-2023-09-02
Date: Sat, 26 Oct 2024 04:22:45 +0000
Message-ID: <280787.rc1817683364@nixpkgs.nixlore.dev>
In-Reply-To: <280787.r2397046303@nixpkgs.nixlore.dev>
References: <280787@nixpkgs.nixlore.dev> <280787.r2397046303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280787#discussion_r1817683364
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rling/package.nix b/pkgs/by-name/rl/rling/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp rling $out/bin
> +    cp dedupe $out/bin
> +    cp getpass $out/bin
> +    cp rehex $out/bin
> +    cp splitlen $out/bin
> +  '';

We need to set the executable bit for these binaries. The simplest way would be to add this line at the end of the phase:

```sh
chmod +x $out/bin/*
```
