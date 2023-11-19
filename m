From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: update manual phases execution instructions
Date: Sun, 19 Nov 2023 22:56:55 +0000
Message-ID: <268591.rc1398512045@nixpkgs.nixlore.dev>
In-Reply-To: <268591.patch.57801428da59@nixpkgs.nixlore.dev>
References: <268591@nixpkgs.nixlore.dev> <268591.patch.57801428da59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268591#discussion_r1398512045
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -119,13 +119,23 @@ phases="${prePhases[*]:-} unpackPhase patchPhase" genericBuild
> [...]
> +```bash
> +phases="${preInstallPhases[*]:-} installPhase ${preFixupPhases[*]:-} fixupPhase installCheckPhase" genericBuild
> +```
> +
> +And this command to run all distribution phases:
> +```bash
> +phases="${preDistPhases[*]:-} distPhase ${postPhases[*]:-}" genericBuild
> +```

I'd avoid mentioning distPhase, it's very rarely used.
