From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Fri, 14 Jun 2024 20:37:26 +0000
Message-ID: <311811.rc1640333119@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632397285@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632397285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1640333119
X-GitHub-Login: abathur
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

I don't think it would work quite like this, but the underlying point is interesting:
- synthesize isn't collecting the underlying lore for the package passed, so this would produce an empty override
- lore is emitted with absolute paths, so we'd need something to relativize and remap it
