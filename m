From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Fri, 26 Jul 2024 05:49:42 +0000
Message-ID: <324248.rc1692543477@nixpkgs.nixlore.dev>
In-Reply-To: <324248.rc1691458044@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.rc1691458044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1692543477
X-GitHub-Login: siddarthkay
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

indeed simpler, I've incorporated this change in my latest commit.
