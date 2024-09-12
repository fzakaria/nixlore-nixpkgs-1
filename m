From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Thu, 12 Sep 2024 15:11:41 +0000
Message-ID: <324248.rc1757080648@nixpkgs.nixlore.dev>
In-Reply-To: <324248.rc1756959899@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.rc1756959899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1757080648
X-GitHub-Login: siddarthkay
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

you're right!
This was an oversight on my part.
Thanks for taking a look.
