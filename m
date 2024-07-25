From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Thu, 25 Jul 2024 13:35:20 +0000
Message-ID: <324248.rc1691456474@nixpkgs.nixlore.dev>
In-Reply-To: <324248.rc1676783897@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.rc1676783897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1691456474
X-GitHub-Login: jakubgs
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

`xcodeBaseDir` is used in the wrapper.
