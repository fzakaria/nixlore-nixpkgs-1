From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Sat, 06 Jul 2024 10:28:53 +0000
Message-ID: <324248.rc1667345492@nixpkgs.nixlore.dev>
In-Reply-To: <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1667345492
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -1,19 +1,39 @@
> [...]
> +        # here exec replaces the shell without creating a new process
> +        # https://www.gnu.org/software/bash/manual/bash.html#index-exec
> +        exec "${xcodebuildPath}" "$@"
> +      fi
> +    done
> +
> +    echo "The installed Xcode version ($currentVer) does not match any of the allowed versions: ${lib.concatStringsSep ", " versions}"
> +    echo "Please update your local Xcode installation to match one of the allowed versions"

Could we use `lib.warn`?
