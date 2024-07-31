From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Wed, 31 Jul 2024 23:34:43 +0000
Message-ID: <331355.rc1699212637@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1699005403@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1699005403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1699212637
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -63,25 +64,28 @@ buildDotnetModule rec {
>      libX11
>    ];
>  
> -  executables = [
> -    nexusmods-app.meta.mainProgram
> -  ];
> +  executables = [ nexusmods-app.meta.mainProgram ];

My suggestion would be to just `let executable = ...` at the top.  `nexusmods-app` is not necessarily the final package we're evaluating here.

There's a similar problem with tests, where `nexusmods-app.tests` and `nexusmods-app-unfree.tests` evaluate to the same thing.

I think ideally we'd avoid referencing ourself in the `callPackage` args, but we probably need `buildDotnetModule` to support `finalAttrs` first.
