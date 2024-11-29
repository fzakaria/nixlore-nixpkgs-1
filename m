From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: fix passthru tests
Date: Fri, 29 Nov 2024 21:16:23 +0000
Message-ID: <354018.rc1863938537@nixpkgs.nixlore.dev>
In-Reply-To: <354018.patch.0462ffbc3070@nixpkgs.nixlore.dev>
References: <354018@nixpkgs.nixlore.dev> <354018.patch.0462ffbc3070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354018#discussion_r1863938537
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -140,15 +141,23 @@ buildDotnetModule (finalAttrs: {
> [...]
>        in
> -      {
> -        serve = runTest "serve" ''
> -          NexusMods.App
> -        '';
> +      # TODO: Currently the CLI commands also launch the GUI, causing the test to fail
> +      # https://github.com/Nexus-Mods/NexusMods.App/issues/2179
> +      lib.optionalAttrs false {

`optional false` seems a bit of a hack, but I think I'd rather do this than comment it out...
