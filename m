From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: 8.10.2 -> 8.12
Date: Tue, 26 Nov 2024 06:27:44 +0000
Message-ID: <356109.rc1857873113@nixpkgs.nixlore.dev>
In-Reply-To: <356109.rc1843428270@nixpkgs.nixlore.dev>
References: <356109@nixpkgs.nixlore.dev> <356109.rc1843428270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356109#discussion_r1857873113
X-GitHub-Login: tomodachi94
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

I'm not sure how to feel about including this flag while it's broken in upstream nix-update. Maybe we should comment it out and/or add it once it's fixed upstream?
