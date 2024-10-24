From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyon: init at 0.49.1
Date: Thu, 24 Oct 2024 07:32:03 +0000
Message-ID: <265693.rc1814425419@nixpkgs.nixlore.dev>
In-Reply-To: <265693.patch.495cd0e79715@nixpkgs.nixlore.dev>
References: <265693@nixpkgs.nixlore.dev> <265693.patch.495cd0e79715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265693#discussion_r1814425419
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dyon/package.nix b/pkgs/by-name/dy/dyon/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  cargoBuildFlags = [ "--examples" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    target=${rust.toRustTargetSpec stdenv.hostPlatform}
> +    mkdir -p $out/bin
> +    cp target/$target/release/examples/dyon target/$target/release/examples/dyonrun $out/bin

```suggestion
    mkdir -p $out/bin
    cp target/*/release/examples/{dyon,dyonrun} $out/bin
```
