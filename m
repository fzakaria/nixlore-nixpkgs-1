From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Sun, 09 Jun 2024 21:40:10 +0000
Message-ID: <311811.rc1632397285@nixpkgs.nixlore.dev>
In-Reply-To: <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1632397285
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -176,6 +178,18 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru = {} // optionalAttrs (singleBinary != false) {
> +    # everything in the single binary gets the same verdict, so we
> +    # override _that case_ with verdicts from separate binaries.
> +    #
> +    # binlore only spots exec in runcon on some platforms (i.e., not
> +    # darwin; I have a note that the behavior may need selinux?)
> +    binlore = (binlore.synthesize coreutils ''
> +      execer can bin/{chroot,env,install,nice,nohup,runcon,sort,split,stdbuf,timeout}

Could not we just use `binlore.synthesize coreutils.override { singleBinary = false; } ""`?
