From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Thu, 25 Jul 2024 13:36:22 +0000
Message-ID: <324248.rc1691458044@nixpkgs.nixlore.dev>
In-Reply-To: <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1691458044
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -1,19 +1,43 @@
> [...]
> +  version = if builtins.length versions > 0 then lib.concatStringsSep "," versions else "unwrapped";
>    # Fails in sandbox. Use `--option sandbox relaxed` or `--option sandbox false`.
>    __noChroot = true;
>    buildCommand = ''
>      mkdir -p $out/bin
>      cd $out/bin
> -    ln -s /usr/bin/xcode-select
> +    ln -s "${xcodebuildWrapper}/bin/xcode-select"

Wouldn't this be simpler?
```suggestion
    ${if versions == [] then ''
    ln -s "${xcodeBaseDir}/Contents/Developer/usr/bin/xcodebuild"
    '' else ''
    ln -s "${xcodebuildWrapper}/bin/xcodebuild"
    ''}
```
