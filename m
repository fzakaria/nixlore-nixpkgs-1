From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtz: init at 2.7.0-rc7-1.43
Date: Tue, 07 Jan 2025 19:05:53 +0000
Message-ID: <367971.rc1905922548@nixpkgs.nixlore.dev>
In-Reply-To: <367971.patch.b3a9b074bd7d@nixpkgs.nixlore.dev>
References: <367971@nixpkgs.nixlore.dev> <367971.patch.b3a9b074bd7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367971#discussion_r1905922548
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +wsjtx.overrideAttrs (old: rec {
> +  pname = "wsjtz";
> +  version = "2.7.0-rc7-1.43";
> +
> +  src = fetchzip {
> +    url = "https://psychz.dl.sourceforge.net/project/wsjt-z/Source/wsjtz-${version}.zip";
> +    hash = "sha256-m+P83S5P9v3NPtifc+XjZm/mAOs+NT9fTWXisxuWtZo=";

```suggestion
    url = "mirror://sourceforge/wsjt-z/Source/wsjtz-${version}.zip";
    hash = "sha256-m+P83S5P9v3NPtifc+XjZm/mAOs+NT9fTWXisxuWtZo=";
```
I think the mirror scheme is preferred for sourceforge.
