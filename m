From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Wed, 12 Jun 2024 05:39:31 +0000
Message-ID: <318872.rc1635842160@nixpkgs.nixlore.dev>
In-Reply-To: <318872.patch.9f4b1064c6c9@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev> <318872.patch.9f4b1064c6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#discussion_r1635842160
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -127,7 +127,14 @@ rec {
> [...]
>    # or https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-text-writing
> -  writeText = name: text: writeTextFile { inherit name text; };
> +  writeText = name: text: writeTextFile {
> +    inherit name text;
> +    derivationArgs = rec {
> +      outputHashAlgo = "sha256";
> +      outputHashMode = "flat";
> +      outputHash = builtins.hashString outputHashAlgo (builtins.toString text);

This is an interesting idea.  I don't think I've seen this type of thing tried before.

I couldn't come up with a reason not to do this, except maybe:

- Does having `writeText` not be fixed output cause a lot of rebuilds in practice?  It feels like it should be relatively trivial (at least compared to everything else Hydra has to do), but I don't really have a good intuition for this.

- Would this change cause any significant amount of increased evaluation time?  (As long as the hashes for all calls to `writeText` aren't calculated at evaluation time, it seems like evaluation time likely wouldn't significantly increase?)

I'm interested in seeing other people's feedback here.

---------------------------

Also, I guess this should go to `staging`, right?
