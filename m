From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Sat, 13 Jul 2024 08:16:01 +0000
Message-ID: <324248.rc1676783897@nixpkgs.nixlore.dev>
In-Reply-To: <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1676783897
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -1,19 +1,39 @@
> [...]
> +  version = lib.concatStringsSep "," versions;
>    # Fails in sandbox. Use `--option sandbox relaxed` or `--option sandbox false`.
>    __noChroot = true;
>    buildCommand = ''
>      mkdir -p $out/bin
>      cd $out/bin
> -    ln -s /usr/bin/xcode-select
> +    ln -s "${xcodebuildWrapper}/bin/xcode-select"

Doesn't this point to `xcodebuildWrapper.outPath/bin/xcode-select`? Wouldn't we want to get this from `xcodeBaseDir` if not `/usr/bin`?
