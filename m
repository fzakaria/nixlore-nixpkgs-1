From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbig2dec: Fix cross-compilation
Date: Tue, 12 Dec 2023 20:23:52 +0000
Message-ID: <273610.c1852748800@nixpkgs.nixlore.dev>
In-Reply-To: <273610@nixpkgs.nixlore.dev>
References: <273610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273610#issuecomment-1852748800
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mindavi I affraid, that following logic could break, because grep some stuff in $configureScript
> 
> ```shell
>     if [[ -f "$configureScript" ]]; then
>         # Add --disable-dependency-tracking to speed up some builds.
>         if [ -z "${dontAddDisableDepTrack:-}" ]; then
>             if grep -q dependency-tracking "$configureScript"; then
>                 prependToVar configureFlags --disable-dependency-tracking
>             fi
>         fi
> 
>         # By default, disable static builds.
>         if [ -z "${dontDisableStatic:-}" ]; then
>             if grep -q enable-static "$configureScript"; then
>                 prependToVar configureFlags --disable-static
>             fi
>         fi
> 
>         if [ -z "${dontPatchShebangsInConfigure:-}" ]; then
>             patchShebangs --build "$configureScript"
>         fi
>     fi
> ```
> 
> But I can change, to $configureScript if you like

I see. Then just keep it as-is :)
