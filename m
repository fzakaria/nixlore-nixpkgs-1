From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-crate-overrides: proc-macro-crate assumes env::var("CARGO")
Date: Mon, 09 Sep 2024 13:31:10 +0000
Message-ID: <336704.rc1750271085@nixpkgs.nixlore.dev>
In-Reply-To: <336704.rc1750241824@nixpkgs.nixlore.dev>
References: <336704@nixpkgs.nixlore.dev> <336704.rc1750241824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336704#discussion_r1750271085
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -357,4 +358,15 @@ in
>      buildInputs = [ atk ];
>    };
>  
> +  # Assumes it can run Command::new(env::var("CARGO")).arg("locate-project")
> +  # https://github.com/bkchr/proc-macro-crate/blame/master/src/lib.rs#L244
> +  proc-macro-crate = attrs: lib.optionalAttrs (lib.versionAtLeast attrs.version "2.0") {
> +    prePatch = (attrs.prePatch or "") + ''

Ask the author directly please, he's not using GitHub anymore: https://lists.sr.ht/~andir/nixpkgs-dev/patches/54642
