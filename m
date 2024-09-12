From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Thu, 12 Sep 2024 14:13:50 +0000
Message-ID: <324248.rc1756959899@nixpkgs.nixlore.dev>
In-Reply-To: <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1756959899
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -1,18 +1,41 @@
> [...]
>    __noChroot = true;
>    buildCommand = ''
>      mkdir -p $out/bin
>      cd $out/bin
> +    ${if versions == [ ] then ''
> +    ln -s "${xcodebuildPath}"
> +    '' else ''
> +    ln -s "${xcodebuildWrapper}"

Shouldn't this be:
```suggestion
    ln -s "${xcodebuildWrapper}/bin/xcode-select"
```
