From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Tue, 11 Jun 2024 03:30:12 +0000
Message-ID: <318647.rc1634128158@nixpkgs.nixlore.dev>
In-Reply-To: <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1634128158
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -44,44 +38,53 @@ buildDotnetModule rec {
> [...]
>      libSM
>      libX11
>    ];
> 
> -  executables = [
> -    nexusmods-app.meta.mainProgram
> -  ];
> +  executables = [ nexusmods-app.meta.mainProgram ];

```suggestion
  executables = [ meta.mainProgram ];
```

Since we're using a recursive attrset anyway
