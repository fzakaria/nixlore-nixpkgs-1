From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: 14.0 -> 14.1
Date: Fri, 26 Jul 2024 22:58:56 +0000
Message-ID: <330069.rc1693677814@nixpkgs.nixlore.dev>
In-Reply-To: <330069.rc1693173119@nixpkgs.nixlore.dev>
References: <330069@nixpkgs.nixlore.dev> <330069.rc1693173119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330069#discussion_r1693677814
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix
> @@ -1,13 +1,24 @@
> [...]
> +
> +  postBuild = lib.optionalString withMsdosfs ''
> +    make -C $BSDSRCDIR/sbin/mount_msdosfs $makeFlags
> +  '';
> +
> +  postInstall = lib.optionalString withMsdosfs ''
> +    make -C $BSDSRCDIR/sbin/mount_msdosfs $makeFlags install
> +  '';

I basically just think its good to keep the existing packaging structure where possible. I don't have much opinion on explicit vs implicit dependency --- I image its not too bad to arrange for NixBSD to install all 3 if its just an implicit dependency.
