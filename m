From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-crate-overrides: proc-macro-crate assumes env::var("CARGO")
Date: Mon, 09 Sep 2024 14:52:28 +0000
Message-ID: <336704.rc1750418969@nixpkgs.nixlore.dev>
In-Reply-To: <336704.rc1750241824@nixpkgs.nixlore.dev>
References: <336704@nixpkgs.nixlore.dev> <336704.rc1750241824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336704#discussion_r1750418969
X-GitHub-Login: SuperSandro2000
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

So we both don't know it, so I assume this was just an oversight. #340790

Also if people try to avoid easy communication, I am not in favor of chasing after them.
