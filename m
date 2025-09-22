From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Mon, 22 Sep 2025 20:39:59 +0000
Message-ID: <330457.rc2370253069@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r2370253069
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/verify.nix b/pkgs/build-support/fetchgit/verify.nix
> @@ -0,0 +1,89 @@
> [...]
> +        gpg --homedir /build --no-default-keyring --keyring $out --import $KEY  # import $KEY
> +      done
> +    '';
> +    gitOnRepo = writeShellApplication {
> +      name = "gitOnRepo";
> +      runtimeInputs = [ git ];
> +      text = ''
> +        git -C "${fetchresult}" -c safe.directory='*' "$@"

Nit: you're quoting a store path here, but not in other bits of shell code.  I don't particularly mind which you do (personally, I'd either pass things in as environment variables then quote the variable, or use `lib.escapeShellArg` again), but consistency across this file would be nice.
