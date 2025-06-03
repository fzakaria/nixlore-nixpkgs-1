From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Tue, 03 Jun 2025 19:55:29 +0000
Message-ID: <412768.rc2124800871@nixpkgs.nixlore.dev>
In-Reply-To: <412768.rc2124717323@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev> <412768.rc2124717323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#discussion_r2124800871
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -709,7 +709,9 @@ let
>        );
>  
>      let
> -      envIsExportable = isAttrs env && !isDerivation env;
> +      mainProgram = env.mainProgram or meta.mainProgram or attrs.pname or null;

I'll incorporate this change when the other PR is merged, as it would fix an [eval error](https://github.com/NixOS/nixpkgs/actions/runs/15368204605/job/43243804338?pr=412768) related to `glibc` that this PR suffers from; then we'll get to see if there are any other sources of breakage.
