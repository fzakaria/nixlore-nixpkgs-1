From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Tue, 20 May 2025 15:38:40 +0000
Message-ID: <409075.rc2098298976@nixpkgs.nixlore.dev>
In-Reply-To: <409075.rc2098086912@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev> <409075.rc2098086912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#discussion_r2098298976
X-GitHub-Login: drupol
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

Great, thanks for letting me know, TIL. I'll take those remarks into account for the next reviews.
Regarding the status of the review I made here, I have set it to "request changes" simply because the commit log and the PR title were not correct, and it has been promptly fixed by the author. I wish making reviews on GH could be more granular, where I could set things are "optional", or even "nit", but it is not. Perhaps the good approach would be to set the review status in "comment" by default?
