From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-list: init at 2.3
Date: Sun, 27 Oct 2024 15:04:39 +0000
Message-ID: <351468.rc1818119966@nixpkgs.nixlore.dev>
In-Reply-To: <351468.patch.58893dc7e136@nixpkgs.nixlore.dev>
References: <351468@nixpkgs.nixlore.dev> <351468.patch.58893dc7e136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351468#discussion_r1818119966
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btrfs-list/package.nix b/pkgs/by-name/bt/btrfs-list/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  patchPhase = ''
> +    substituteInPlace btrfs-list --replace-fail /usr/bin/perl ${lib.getExe perl}
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp btrfs-list $out/bin/

```suggestion
    install -Dm755 btrfs-list -t $out/bin
```
