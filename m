From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 23:01:16 +0000
Message-ID: <361114.rc1866742050@nixpkgs.nixlore.dev>
In-Reply-To: <361114.r2474102193@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev> <361114.r2474102193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#discussion_r1866742050
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writable-dir-wrapper/default.nix b/pkgs/build-support/writable-dir-wrapper/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +
> +  # Inputs
> +
> +  *`options`* (Attribute set)
> +
> +  : Set of options for the wrapper.
> +
> +    `name` (String)

Is there any reason to actually change the name of the script here?

I think it would be better to just have a static name similar to `make{,Binary}Wrapper` rather than each derivation possibly having their own name for this script. It'd probably avoid a lot of somewhat confusing install/fixupPhases
