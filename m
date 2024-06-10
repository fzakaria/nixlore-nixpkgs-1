From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Mon, 10 Jun 2024 01:28:26 +0000
Message-ID: <318647.rc1632482477@nixpkgs.nixlore.dev>
In-Reply-To: <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1632482477
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -44,23 +39,23 @@ buildDotnetModule rec {
> [...]
>    ];
> 
>    runtimeDeps = [
>      fontconfig
>      libICE
>      libSM
>      libX11
> +    (lib.getExe (_7zz.override { inherit enableUnfree; }))

Correct me if I'm wrong, but I think you just pass the package?

```suggestion
    (_7zz.override { inherit enableUnfree; })
```
