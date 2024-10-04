From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makemkv: 1.17.7 -> 1.17.8, add updateScript
Date: Fri, 04 Oct 2024 14:50:20 +0000
Message-ID: <346220.rc1787838663@nixpkgs.nixlore.dev>
In-Reply-To: <346220.rc1786947694@nixpkgs.nixlore.dev>
References: <346220@nixpkgs.nixlore.dev> <346220.rc1786947694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346220#discussion_r1787838663
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
> @@ -83,6 +86,32 @@ mkDerivation {
> [...]
> +          # shellcheck disable=SC2016
> +          curl --fail --silent 'https://forum.makemkv.com/forum/viewtopic.php?f=3&t=224' \
> +            | nokogiri -e 'puts $_.css("head title").first.text.match(/\bMakeMKV (\d+\.\d+\.\d+) /)[1]'
> +        }
> +        oldVersion=${lib.escapeShellArg version}
> +        newVersion=$(get_version)
> +        update-source-version makemkv "$(get_version)" --source-key=passthru.srcs.src_bin
> +        sed -i -e "s/""$newVersion""/""$oldVersion""/" "pkgs/applications/video/makemkv/default.nix" # reset version so we can run for the second hash

I changed to use `--ignore-same-version`, let me know what you think.
