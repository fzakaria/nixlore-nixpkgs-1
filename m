From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Thu, 14 Nov 2024 23:45:05 +0000
Message-ID: <355753.rc1843018003@nixpkgs.nixlore.dev>
In-Reply-To: <355753.rc1842841758@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev> <355753.rc1842841758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#discussion_r1843018003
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

`fetch-deps` just does lockfile generation.  It's often called from `updateScript`, but can be run on its own.  Quite a few packages only have `fetch-deps`.

I've been thinking it would be nice to have some sort of abstraction of lockfile generation, but I'm not exactly sure where to start.  I noticed that `nix-update` has `--generate-lockfile`, but it looks like that might only understand cargo lockfiles.
