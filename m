From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Mon, 18 Mar 2024 22:22:59 +0000
Message-ID: <280501.rc1529363778@nixpkgs.nixlore.dev>
In-Reply-To: <280501.r1944338510@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.r1944338510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1529363778
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cegui/default.nix b/pkgs/development/libraries/cegui/default.nix
> @@ -47,6 +48,12 @@ stdenv.mkDerivation {
> [...]
>    passthru.updateScript = unstableGitUpdater {
>      branch = "v0";
> +    # The above branch is separate from the branch with tags, so the updater doesn't pick them up
> +    # This is what would be used to handle upstream's format, if it was able to see the tags
> +    tagPrefix = "v";
> +    tagConverter = writeShellScript "cegui-tag-converter.sh" ''
> +      sed -e 's/-/./g'
> +    '';

this seems like a shame, but i don't know how to fix it.
