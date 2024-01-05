From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Fri, 05 Jan 2024 13:45:49 +0000
Message-ID: <278907.rc1442908315@nixpkgs.nixlore.dev>
In-Reply-To: <278907.r1805976914@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev> <278907.r1805976914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#discussion_r1442908315
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/redbean/package.nix b/pkgs/by-name/ra/redbean/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dontFixup = true; # essential, otherwise cosmopolitcan libc exec-header gets corrupted
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    ls -la
> +    mv redbean.com $out/bin/redbean.com
> +    bin="$out/bin/redbean.com"
> +    chmod 755 $bin

All of this can be consolidated in a single command.
```suggestion
    install -D $src $out/bin/redbean.com
```
`755` is the default mode in `install`, but if you want to be explicit, you can add `-m 755` to the command
