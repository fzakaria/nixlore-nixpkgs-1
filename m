From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Fri, 17 Jan 2025 11:14:13 +0000
Message-ID: <369259.rc1920019197@nixpkgs.nixlore.dev>
In-Reply-To: <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1920019197
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/no-umu-version-json.patch b/pkgs/by-name/um/umu-launcher-unwrapped/no-umu-version-json.patch
> @@ -0,0 +1,22 @@
> [...]
> +
> + .PHONY: version
> +@@ -151,7 +151,7 @@ clean:
> + 	@rm -rf -v $(OBJDIR) umu/umu_version.json ./$(RELEASEDIR) $(RELEASEDIR).tar.gz
> +
> +
> +-RELEASEDIR := $(PROJECT)-$(shell git describe --abbrev=0)
> ++RELEASEDIR := $(PROJECT)-@version@

This patch could be avoided by overriding `RELEASEDIR` explicitly in `makeFlags`.

If it matters, we know `$(PROJECT)` should always be `umu-launcher`. But I think for our purposes `RELEASEDIR` could be any string?
