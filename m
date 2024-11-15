From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: 8.10.2 -> 8.12
Date: Fri, 15 Nov 2024 09:09:38 +0000
Message-ID: <356109.rc1843428270@nixpkgs.nixlore.dev>
In-Reply-To: <356109.patch.a3b161e1f6ae@nixpkgs.nixlore.dev>
References: <356109@nixpkgs.nixlore.dev> <356109.patch.a3b161e1f6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356109#discussion_r1843428270
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -230,7 +230,13 @@ rec {
> [...]
>            attrPath = updateAttrPath;
> -          extraArgs = [ "--url=https://github.com/gradle/gradle" ];
> +          extraArgs = [
> +            "--url=https://github.com/gradle/gradle"
> +            # Gradle’s .0 releases are tagged as `vX.Y.0`, but the actual
> +            # release version omits the `.0`, so we’ll wanto to only capture
> +            # the version up but not including the the trailing `.0`.
> +            "--version-regex=^v(\\d+\\.\\d+(?:\\.[1-9]\\d?)?)(\\.0)?$"

Right now this’ll cause [nix-update](https://github.com/Mic92/nix-update) to crash, but I’ll open an issue.
