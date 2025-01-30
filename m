From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diversion-cli: init at 0.7.195
Date: Thu, 30 Jan 2025 08:11:58 +0000
Message-ID: <372202.rc1935175540@nixpkgs.nixlore.dev>
In-Reply-To: <372202.patch.d7c516c65392@nixpkgs.nixlore.dev>
References: <372202@nixpkgs.nixlore.dev> <372202.patch.d7c516c65392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372202#discussion_r1935175540
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diversion-cli/package.nix b/pkgs/by-name/di/diversion-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  phases = [ "installPhase" ];
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    install -D $src $out/bin/dv
> +
> +    export PATH="$out/bin:$PATH"
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p "$out/bin"
    install -D $src $out/bin/dv
    runHook postInstall
  '';
```
No need to set $PATH (it only affects the build environment)
