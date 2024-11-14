From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Thu, 14 Nov 2024 20:20:26 +0000
Message-ID: <355753.rc1842841758@nixpkgs.nixlore.dev>
In-Reply-To: <355753.patch.3d38ecca0cea@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev> <355753.patch.3d38ecca0cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#discussion_r1842841758
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
> @@ -8,22 +8,24 @@
>  { package ? null
>  , maintainer ? null
>  , predicate ? null
> +, get-script ? pkg: pkg.updateScript or null

@jtojnar would you mind taking a look at the update.nix changes?

I've used it to implement `update-dotnet-lockfiles.nix`, which is quite similar but uses a different attribute.  This way it benefits from parallel execution, log aggregation and all the other good stuff the python script does.

I was wondering if aliases should just be unconditionally disabled?
