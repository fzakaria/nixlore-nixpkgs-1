From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Tue, 20 May 2025 14:55:19 +0000
Message-ID: <409075.rc2098198488@nixpkgs.nixlore.dev>
In-Reply-To: <409075.rc2098086912@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev> <409075.rc2098086912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#discussion_r2098198488
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/ms-edit/package.nix b/pkgs/by-name/ms/ms-edit/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-DEzjfrXSmum/GJdYanaRDKxG4+eNPWf5echLhStxcIg=";
> +  # Requires nightly features
> +  env.RUSTC_BOOTSTRAP = 1;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

It is fine to use `finalAttrs.meta.mainProgram`; `lib.getExe` depends on `meta.mainProgram`, so it already has semantic effect, and if `meta.mainProgram` changes (say in an override), this would also need to change to avoid breaking the build.

@drupol, I of course don’t think this constitutes harassment (and @RossSmyth explicitly disclaimed seeing it that way), but I see you doing a lot of reviews with many nitpicks of the “human linter” variety. In cases like this, where the thing you’re suggesting replacing is actually fine and the consensus convention you’re citing doesn’t actually exist, that’s certainly harmful for contributors. I share the desire for a high‐quality Nixpkgs, but we should only complain about trivial things like this if we are sure that they are harmful and can *explain why*. Even in that case, for a machine‐detectable pattern, working on machine linting would be more scalable and less off‐putting to contributors, because you of course cannot review every PR so there will always be both existing and new uses of such patterns.
