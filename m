From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions.nix_2_26: init at 2.26.1
Date: Tue, 28 Jan 2025 09:11:05 +0000
Message-ID: <375856.rc1931784387@nixpkgs.nixlore.dev>
In-Reply-To: <375856.rc1930525386@nixpkgs.nixlore.dev>
References: <375856@nixpkgs.nixlore.dev> <375856.rc1930525386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375856#discussion_r1931784387
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/2_26/dependencies.nix b/pkgs/tools/package-management/nix/2_26/dependencies.nix
> @@ -0,0 +1,201 @@
> [...]
> +        "--with-container"
> +        "--with-context"
> +        "--with-coroutine"
> +      ];
> +    }).overrideAttrs
> +      (old: {
> +        # Need to remove `--with-*` to use `--with-libraries=...`
> +        buildPhase = lib.replaceStrings [ "--without-python" ] [ "" ] old.buildPhase;

It seems that @Ericson2314 [was working around something](https://github.com/NixOS/nix/commit/0b539dea4a380235696db6265215a8cca0f33821#diff-1904adb2564cf5e20a791943a2f426eb6c9525ef341476e729c9325797e8c96b).
I don't know the intricacies of this.
