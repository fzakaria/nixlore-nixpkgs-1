From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makemkv: 1.17.7 -> 1.17.8, add updateScript
Date: Thu, 03 Oct 2024 23:46:55 +0000
Message-ID: <346220.rc1786947694@nixpkgs.nixlore.dev>
In-Reply-To: <346220.patch.98e703bdef01@nixpkgs.nixlore.dev>
References: <346220@nixpkgs.nixlore.dev> <346220.patch.98e703bdef01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346220#discussion_r1786947694
X-GitHub-Login: jchv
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

There's a neat trick that jtojnar showed me for this:

https://github.com/NixOS/nixpkgs/pull/303338/files#diff-0db575906e06e7203d35dc33d6b8b6649f9cfbc4ad157606d40ecf9422650142R11

Basically, use a "dummy" version for the first run (in this case the new version but prefixed with an underscore) and then the final correct version for the second run. Something like this:

```sh
update-source-version makemkv "_$newVersion" --source-key=passthru.srcs.src_bin
update-source-version makemkv "$newVersion" --source-key=passthru.srcs.src_oss
```

It's still a hack/workaround but I think I slightly prefer avoiding the `sed` invocation. WDYT?

(P.S.: Even if you don't like this, I'd at least suggest replacing the repeated calls to `$(get_version)` with the `$newVersion` variable you already are setting, unless I missed some reason why it must be called multiple times.)
