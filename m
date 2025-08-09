From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc-reveng: init at 3.0.6
Date: Sat, 09 Aug 2025 21:43:23 +0000
Message-ID: <375220.rc2264992249@nixpkgs.nixlore.dev>
In-Reply-To: <375220.patch.1628102aec79@nixpkgs.nixlore.dev>
References: <375220@nixpkgs.nixlore.dev> <375220.patch.1628102aec79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375220#discussion_r2264992249
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crc-reveng/package.nix b/pkgs/by-name/cr/crc-reveng/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  patches = [
> +    ./no_exe_extension_for_unix.patch
> +    ./do_not_hardcode_gcc_in_makefile.patch
> +  ] ++ (if stdenv.hostPlatform.is64bit then [ ./configure_for_64_bit_system.patch ] else [ ]);
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
```
add preInstall postInstall
