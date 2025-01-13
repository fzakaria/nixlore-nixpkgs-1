From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec2bin: init at 1.51
Date: Mon, 13 Jan 2025 18:27:36 +0000
Message-ID: <370834.rc1913635513@nixpkgs.nixlore.dev>
In-Reply-To: <370834.patch.62bcaff544db@nixpkgs.nixlore.dev>
References: <370834@nixpkgs.nixlore.dev> <370834.patch.62bcaff544db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370834#discussion_r1913635513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srec2bin/package.patch b/pkgs/by-name/sr/srec2bin/package.patch
> @@ -0,0 +1,70 @@
> [...]
> +-	@echo Linking $@
> +-	$(LD) -o $@ $^ $(LDFLAGS)
> ++	$(CC) -o $@ $^ $(LDFLAGS)
> +
> + $(BINSPLIT_EXE): $(BINSPLIT_OBJS)
> +-	@echo Linking $@
> +-	$(LD) -o $@ $^ $(LDFLAGS)
> ++	$(CC) -o $@ $^ $(LDFLAGS)

TBH I would just keep the LD variable here and the fallback above to keep the patch size smaller.
