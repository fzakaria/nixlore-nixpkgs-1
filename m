From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts.youtube-chat: refactor
Date: Mon, 10 Mar 2025 17:36:17 +0000
Message-ID: <388473.rc1987744964@nixpkgs.nixlore.dev>
In-Reply-To: <388473.patch.15abd7c21430@nixpkgs.nixlore.dev>
References: <388473@nixpkgs.nixlore.dev> <388473.patch.15abd7c21430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388473#discussion_r1987744964
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
> @@ -75,9 +76,20 @@ lib.makeOverridable (
> [...]
> +          // lib.optionalAttrs (runtime-dependencies != [ ]) {
> +            extraWrapperArgs =
> +              [
> +                "--prefix"
> +                "PATH"
> +                ":"
> +              ]
> +              ++ (map lib.makeBinPath runtime-dependencies)

```suggestion
              ++ (lib.makeBinPath runtime-dependencies)
```
Otherwise you get a type error.
