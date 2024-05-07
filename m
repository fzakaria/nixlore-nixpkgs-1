From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Tue, 07 May 2024 09:05:09 +0000
Message-ID: <301260.rc1592082572@nixpkgs.nixlore.dev>
In-Reply-To: <301260.rc1591232706@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev> <301260.rc1591232706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#discussion_r1592082572
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-scripts/package.nix b/pkgs/by-name/li/linux-scripts/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +, lzop
> +, xz
> +, zstd
> +}:
> +
> +let
> +  # Raw unwrapped scripts.
> +  scriptsRaw = stdenvNoCC.mkDerivation {

The idea here was that this way, the Linux tar ball is extracted in a flat way. 

~~If I use~~

```
  } ''
  unpackFile ${linuxHeaders.src}
  ls -la
  exit 1
```

~~in the `runCommand`, it unpacks everything into `linux-6.7`. And I'm not sure how to safely entering that directory without hacky code parsing the version from `linuxHeaders.version`.~~ 

~~But I think I also can achieve the same without runCommand~~
