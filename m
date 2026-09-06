From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sun, 06 Sep 2026 03:11:16 +0000
Message-ID: <560397.rc3942799360@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.861b2d9d6824@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.861b2d9d6824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3942799360
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260906031116.dP39lvZ-Kxodi2-DP2S5Rw9DOt5hWmR6ivFE_j1KOTc@z>

> diff --git a/pkgs/by-name/su/suwayomi-webui/package.nix b/pkgs/by-name/su/suwayomi-webui/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp -a build $out
> +
> +    runHook postInstall
> +  '';

In my personal package, i use the following phases:

```nix
  postPatch = ''
    substituteInPlace package.json \
      --replace-fail "project" "suwayomi-webui"

    patchShebangs node_modules/vite/bin/vite.js
  '';

  preBuild = ''
    pnpm setup-env-files
  '';

  postBuild = ''
    echo "r${finalAttrs.revision}" > build/revision
    pnpm build-md5
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/suwayomi-server
    cp -a build $out/share/suwayomi-webui
    mv buildZip/md5sum $out/share/suwayomi-server

    runHook postInstall
  '';
```

I don't know whether the vite patch is necessary, but i am pretty sure that suwayomi-server checks the build checksum and revision and such. Might have chaged, let me know if this doesn't hold up anymore!
