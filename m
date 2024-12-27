From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taskwarrior3: fix version and add versionCheckHook test
Date: Fri, 27 Dec 2024 11:42:21 +0000
Message-ID: <368520.rc1898464064@nixpkgs.nixlore.dev>
In-Reply-To: <368520.patch.c5f91fe86cc1@nixpkgs.nixlore.dev>
References: <368520@nixpkgs.nixlore.dev> <368520.patch.c5f91fe86cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368520#discussion_r1898464064
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
> @@ -90,6 +93,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

```suggestion
  versionCheckProgram = "${placeholder "out"}/bin/task";
```
I remember someone somewhere saying that `finalAttrs.meta.*` is a bad idea for some reason. I can't remember why, or if it's even a anti-pattern in the first place, but do let me know if this should be changed.
