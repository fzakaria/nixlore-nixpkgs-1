From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sat, 04 Jan 2025 00:14:41 +0000
Message-ID: <369259.rc1902247055@nixpkgs.nixlore.dev>
In-Reply-To: <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1902247055
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/no-umu-version-json.patch b/pkgs/by-name/um/umu-launcher-unwrapped/no-umu-version-json.patch
> @@ -0,0 +1,22 @@
> [...]
> +--- a/Makefile.in
> ++++ b/Makefile.in
> +@@ -50,7 +50,7 @@ fix_shebangs:
> + umu/umu_version.json: umu/umu_version.json.in
> + 	$(info :: Updating $(@) )
> + 	cp $(<) $(<).tmp
> +-	sed 's|##UMU_VERSION##|$(shell git describe --always --long --tags)|g' -i $(<).tmp
> ++	sed 's|##UMU_VERSION##|@version@|g' -i $(<).tmp

Could we upstream a change where `UMU_VERSION` can be specified as a make flag (defaulting to using `git describe`) so that we can just specify that flag instead of patching the makefile?

Of course, this is fine for now.
