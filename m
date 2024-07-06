From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: bootstrap from source
Date: Sat, 06 Jul 2024 19:56:00 +0000
Message-ID: <324982.rc1667426613@nixpkgs.nixlore.dev>
In-Reply-To: <324982.rc1667331636@nixpkgs.nixlore.dev>
References: <324982@nixpkgs.nixlore.dev> <324982.rc1667331636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324982#discussion_r1667426613
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdmd/package.nix b/pkgs/by-name/gd/gdmd/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 dmd-script $out/bin/gdmd
> +    install -Dm644 dmd-script.1 $out/share/man/man1/gdmd.1
> +    wrapProgram $out/bin/gdmd \
> +      --prefix PATH : ${lib.makeBinPath [ gdc perl ]}

Ah you're right, the script's shebang is already patched to point to perl's store path and the path to GDC is set as well.
