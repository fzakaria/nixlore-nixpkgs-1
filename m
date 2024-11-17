From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sun, 17 Nov 2024 02:49:27 +0000
Message-ID: <265771.rc1845277428@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1845277428
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,186 @@
> [...]
>    ];
>  
> -  installPhase = ''
> -    runHook preInstall
> +  runtimeDependencies = [
> +    libappindicator
> +    libayatana-appindicator
> +  ];

Tauri apps will only use one or the other, so there's no need to have both of these. I believe the upstream recommendation is `libayatana-appindicator`

We also shouldn't be using `patchelf` here at all as we are compiling from source. Instead, we can patch the crate to use the proper path like [this](https://github.com/NixOS/nixpkgs/blob/cd43d6867192ddfb98ba106065a89790e2722b3f/pkgs/by-name/ca/cargo-tauri/test-app.nix#L23-L26)
