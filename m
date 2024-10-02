From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Wed, 02 Oct 2024 16:28:16 +0000
Message-ID: <324183.rc1784866932@nixpkgs.nixlore.dev>
In-Reply-To: <324183.patch.ad3a9e9cab0a@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev> <324183.patch.ad3a9e9cab0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#discussion_r1784866932
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/avdump3 $out/bin
> +    mv * $out/share/avdump3
> +    cat > $out/bin/avdump3 <<EOF
> +    #!/bin/sh

nit: i'm a little against this style of shebang, even if it _would_ work.

there's stylistic reasons and there's a logical reason as well. stylistically, i think having a direct path shebang is contrary to nixpkgs' whole goal of declarativeness. logically, while this shebang will have relatively consistent behavior on NixOS, on other distros that use Nix as a package manager `/bin/sh` can point to the literal `sh` executable, an older version of `bash`, something minimal like `dash`, etc etc.

Can you instead change this whole bit into a `writeShellScript` style derivation?
