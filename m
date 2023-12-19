From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.rlax: fix build
Date: Tue, 19 Dec 2023 23:11:06 +0000
Message-ID: <275438.rc1432024428@nixpkgs.nixlore.dev>
In-Reply-To: <275438.patch.f1166a3501bf@nixpkgs.nixlore.dev>
References: <275438@nixpkgs.nixlore.dev> <275438.patch.f1166a3501bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275438#discussion_r1432024428
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rlax/default.nix b/pkgs/development/python-modules/rlax/default.nix
> @@ -1,39 +1,69 @@
> [...]
>  
> -  buildInputs = [
> +  patches = [
> +    (fetchpatch {
> +      name = "replace-deprecated-chex-assertions";
> +      url = "https://github.com/google-deepmind/rlax/commit/30e7913a1102667137654d6e652a6c4b9e9ba1f4.patch";
> +      hash = "sha256-OPnuTKEtwZ28hzR1660v3DcktxTYjhR1xYvFbQvOhgs=";
> +    })

Let's add a comment explaining why this patch is necessary and when it can be safely removed
