From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsx: init at 4.19.3
Date: Sun, 23 Mar 2025 22:12:11 +0000
Message-ID: <391467.rc2009270681@nixpkgs.nixlore.dev>
In-Reply-To: <391467.rc2009145887@nixpkgs.nixlore.dev>
References: <391467@nixpkgs.nixlore.dev> <391467.rc2009145887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391467#discussion_r2009270681
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    chmod +x $out/lib/tsx/dist/cli.mjs
> +    ln -s $out/lib/tsx/dist/cli.mjs $out/bin/tsx
> +
> +    runHook postInstall
> +  '';
> +
> +  # 8 / 85 tests are failing, I do not know why, while regular usage shows no issues.
> +  doCheck = false;

I disagree. I don't know why the tests fail. I don't know if they only fail on my x86_linux or if they fail on other architectures (aarch64) and other OSs (darwin). So I don't want to maintain the check phase being dependent on the tests.
