From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containeryard: init at 0.3.12
Date: Sat, 01 Aug 2026 23:07:41 +0000
Message-ID: <371544.rc3696881798@nixpkgs.nixlore.dev>
In-Reply-To: <371544.patch.f9e63804f2a5@nixpkgs.nixlore.dev>
References: <371544@nixpkgs.nixlore.dev> <371544.patch.f9e63804f2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371544#discussion_r3696881798
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/containeryard/package.nix b/pkgs/by-name/co/containeryard/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  versionCheckProgram = "${placeholder "out"}/bin/yard";
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Declarative, reproducible, and reusable decentralized approach for defining containers";
> +    homepage = "https://github.com/mcmah309/containeryard";
> +    changelog = "https://github.com/mcmah309/containeryard/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/mcmah309/containeryard/releases/tag/${finalAttrs.src.tag}";
```
