From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwaylandvideobridge: 0.2 -> 0.3.0
Date: Wed, 13 Dec 2023 20:36:29 +0000
Message-ID: <273456.rc1425858800@nixpkgs.nixlore.dev>
In-Reply-To: <273456.patch.d330730a59c5@nixpkgs.nixlore.dev>
References: <273456@nixpkgs.nixlore.dev> <273456.patch.d330730a59c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273456#discussion_r1425858800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/xwaylandvideobridge/default.nix b/pkgs/tools/wayland/xwaylandvideobridge/default.nix
> @@ -14,14 +14,11 @@
> [...]
> -  src = fetchFromGitLab {
> -    domain = "invent.kde.org";
> -    owner = "system";
> -    repo = "xwaylandvideobridge";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-79Z4BH7C85ZF+1Zivs3bTey7IdUnaDKhvZxzL6sDqUs=";
> +  src = fetchurl {
> +    url = "https://download.kde.org/stable/xwaylandvideobridge/xwaylandvideobridge-${finalAttrs.version}.tar.xz";

```suggestion
    url = "mirror://kde/stable/xwaylandvideobridge/xwaylandvideobridge-${finalAttrs.version}.tar.xz";
```
