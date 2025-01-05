From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: 8.10.2 -> 8.12
Date: Sun, 05 Jan 2025 20:21:34 +0000
Message-ID: <356109.rc1903333714@nixpkgs.nixlore.dev>
In-Reply-To: <356109.rc1843428270@nixpkgs.nixlore.dev>
References: <356109@nixpkgs.nixlore.dev> <356109.rc1843428270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356109#discussion_r1903333714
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

The nix-update issue [got fixed](https://github.com/Mic92/nix-update/pull/313) in the meantime, so restored the flag.
