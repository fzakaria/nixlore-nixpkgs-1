From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junest: fix --version flag
Date: Wed, 30 Oct 2024 03:32:58 +0000
Message-ID: <350561.rc1821810699@nixpkgs.nixlore.dev>
In-Reply-To: <350561.patch.0f4ede258d2b@nixpkgs.nixlore.dev>
References: <350561@nixpkgs.nixlore.dev> <350561.patch.0f4ede258d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350561#discussion_r1821810699
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junest/package.nix b/pkgs/by-name/ju/junest/package.nix
> @@ -14,11 +14,17 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      cp -r $src/bin/ $out/
>      cp -r $src/lib/ $out/
> +    # cp -r $src/VERSION $out/
> +    substituteInPlace $out/bin/junest --replace-fail '$(cat "$JUNEST_BASE"/VERSION)' ${version}
>      substituteInPlace $out/lib/core/common.sh --replace-fail "wget" ${lib.getExe wget}
> +
> +    runHook postInstall
>    '';

bonus: to test `--version` works correctly, add a https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
