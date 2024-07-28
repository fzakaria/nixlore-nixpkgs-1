From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdmd: init at 0.1.0-unstable-2024-05-30
Date: Sun, 28 Jul 2024 08:39:26 +0000
Message-ID: <330572.rc1694182758@nixpkgs.nixlore.dev>
In-Reply-To: <330572.rc1694158797@nixpkgs.nixlore.dev>
References: <330572@nixpkgs.nixlore.dev> <330572.rc1694158797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330572#discussion_r1694182758
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdmd/package.nix b/pkgs/by-name/gd/gdmd/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --subst-var-by gdc_dir ${gdc}/bin
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 dmd-script $out/bin/gdmd
> +    install -Dm644 dmd-script.1 $out/share/man/man1/gdmd.1

Thanks, applied a similar change that uses `installFlags`.
