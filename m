From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Tue, 19 Mar 2024 14:47:13 +0000
Message-ID: <296461.rc1530528712@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1529822993@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1529822993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1530528712
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    ninjaBuildPhase
> +    cp -r libmambapy ../libmambapy
> +    cd ../libmambapy
> +    pypaBuildPhase
> +    runHook postBuild

(which means that this phase is only "correct" if the hooks are idempotent; tracking in https://github.com/NixOS/nixpkgs/issues/296544)
