From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sun, 22 Dec 2024 16:07:26 +0000
Message-ID: <330567.rc1894981314@nixpkgs.nixlore.dev>
In-Reply-To: <330567.patch.f30794e0d528@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.patch.f30794e0d528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894981314
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -72,6 +72,7 @@ let
>        chunkSize,
>        checkMeta ? true,
>        includeBroken ? true,
> +      includeSubpackages ? evalSystem != "aarch64-darwin" && evalSystem != "x86_64-darwin",

Those checks are related to pkgsLLVM specifically, so I think it's the wrong place to put this knowledge.

Assume we are going to add e.g. pkgsStatic eventually, too - we might need different conditions here.

Is this even needed with the "if darwin then self" check you currently have in `stage.nix`?
