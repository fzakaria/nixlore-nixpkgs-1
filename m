From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retrospy: fix icon resolution
Date: Mon, 13 May 2024 08:57:32 +0000
Message-ID: <311127.rc1598117183@nixpkgs.nixlore.dev>
In-Reply-To: <311127.patch.5bb1386bb541@nixpkgs.nixlore.dev>
References: <311127@nixpkgs.nixlore.dev> <311127.patch.5bb1386bb541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311127#discussion_r1598117183
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrospy/package.nix b/pkgs/by-name/re/retrospy/package.nix
> @@ -57,18 +65,13 @@ buildDotnetModule {
> [...]
>    passthru.updateScript = ./update.sh;
>  
>    desktopItems = map
>      (e: (makeDesktopItem {
>        name = e;
>        exec = e;
> -      icon = "${placeholder "out"}/share/retrospy/${e}.ico";
> +      icon = "${retrospy-icons}/share/retrospy/${e}.ico";

```suggestion
      icon = e;
```
