From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] urh: 2.9.6 -> 2.9.8; install desktop file
Date: Fri, 22 Nov 2024 14:16:37 +0000
Message-ID: <357930.rc1853982473@nixpkgs.nixlore.dev>
In-Reply-To: <357930.patch.ed052e8ac2f5@nixpkgs.nixlore.dev>
References: <357930@nixpkgs.nixlore.dev> <357930.patch.ed052e8ac2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357930#discussion_r1853982473
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
> @@ -25,12 +30,36 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      exec = "urh";
> +      icon = "urh";
> +      desktopName = "Universal Radio Hacker";
> +      categories = [ "HamRadio" ];

```suggestion
      categories = [ "Network" "HamRadio" ];
```
As an additional category, HamRadio should also have a main category. I would suggest Network, see https://specifications.freedesktop.org/menu-spec/latest/additional-category-registry.html.
