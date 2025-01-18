From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sat, 18 Jan 2025 05:14:32 +0000
Message-ID: <369259.rc1920964818@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1920017564@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1920017564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1920964818
X-GitHub-Login: diniamo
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

Pointless, the patch will simply fail when updating, and the person updating the package can just remove it. Although I will add a note.
