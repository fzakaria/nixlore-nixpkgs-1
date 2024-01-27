From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Sat, 27 Jan 2024 03:56:28 +0000
Message-ID: <283860.rc1468310596@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1467036533@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1467036533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1468310596
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  in ''
> +    runHook preInstall
> +
> +    mkdir -p $out $out/bin
> +    dpkg -x $src $out
> +    mv $out/opt/Moneydance/lib $out/libexec
> +    rm -rf $out/opt
> +    makeWrapper ${jdk}/bin/java $out/bin/moneydance --add-flags "${flags}"

You're right, overriding with the `enableJavaFX` argument worked through OfBorg's eval, but the others didn't, even though local builds worked in all configurations. Hm, must be something specific to how the Java packages are built.
