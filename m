From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kazumi: init at 1.4.1
Date: Sat, 02 Nov 2024 17:26:25 +0000
Message-ID: <346472.rc1826605766@nixpkgs.nixlore.dev>
In-Reply-To: <346472.patch.f321425bf9e6@nixpkgs.nixlore.dev>
References: <346472@nixpkgs.nixlore.dev> <346472.patch.f321425bf9e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346472#discussion_r1826605766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +        inherit version src;
> +        inherit (src) passthru;
> +        patchPhase = ''
> +          runHook prePatch
> +          substituteInPlace linux/CMakeLists.txt --replace-fail '# Include ALSA' 'find_package(PkgConfig REQUIRED)'
> +          substituteInPlace linux/CMakeLists.txt --replace-fail 'find_package(ALSA REQUIRED)' 'pkg_check_modules(ALSA REQUIRED alsa)'
> +          runHook postPatch
> +        '';

```suggestion
        postPatch = ''
          substituteInPlace linux/CMakeLists.txt \
            --replace-fail '# Include ALSA' 'find_package(PkgConfig REQUIRED)' \
            --replace-fail 'find_package(ALSA REQUIRED)' 'pkg_check_modules(ALSA REQUIRED alsa)'
        '';
```
