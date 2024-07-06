From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: bootstrap from source
Date: Sat, 06 Jul 2024 08:43:19 +0000
Message-ID: <324982.rc1667331636@nixpkgs.nixlore.dev>
In-Reply-To: <324982@nixpkgs.nixlore.dev>
References: <324982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324982#discussion_r1667331636
X-GitHub-Login: CyberShadow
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

Would it be possible to avoid `wrapProgram`? It's OK for programs which don't need to run other (user-specified) programs, but e.g. `wrapProgram` will cause `gdmd -run user_program.d` to inherit the variables specified in the `wrapProgram` arguments - ideally, `user_program` would see an unmodified environment, without `perl` etc.
