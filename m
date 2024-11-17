From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: fetch from the original fossil instance; 1.2 -> 1.2.1
Date: Sun, 17 Nov 2024 19:20:03 +0000
Message-ID: <355278.rc1845565848@nixpkgs.nixlore.dev>
In-Reply-To: <355278.patch.d8061ae7a3ad@nixpkgs.nixlore.dev>
References: <355278@nixpkgs.nixlore.dev> <355278.patch.d8061ae7a3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355278#discussion_r1845565848
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -3,19 +3,18 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "ObjFW";
> -    repo = "ObjFW";
> -    rev = "refs/tags/1.2-release";
> -    hash = "sha256-nGajiLYwkIDyJujN2zWULkQXKV2A2wzjYl9IoZBU/N4=";
> +  src = fetchfossil {
> +    url = "https://objfw.nil.im/home";
> +    rev = "559577af46b079d5d096971f35d0509c2900cd1d83cbb4a44582192481b18b6f";

```suggestion
    rev = "${finalAttrs.version}-release";
```
Does this work? 

Just curious since I see a package doing `rev = "ver_" + lib.replaceStrings [ "." ] [ "_" ] version;` which matches the tags in that repo.
