From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u001-font: add mirror
Date: Mon, 01 Apr 2024 14:02:57 +0000
Message-ID: <300678.rc1546364355@nixpkgs.nixlore.dev>
In-Reply-To: <300678.patch.fe13f29a5654@nixpkgs.nixlore.dev>
References: <300678@nixpkgs.nixlore.dev> <300678.patch.fe13f29a5654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300678#discussion_r1546364355
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/u001/default.nix b/pkgs/data/fonts/u001/default.nix
> @@ -5,8 +5,11 @@ stdenvNoCC.mkDerivation rec {
>    version = "unstable-2016-08-01"; # date in the zip file, actual creation date unknown
>  
>    src = fetchzip {
> -    url = "https://fontlibrary.org/assets/downloads/u001/3ea00b3c0c8fa6ce4373e5766fafd651/u001.zip";
> -    sha256 = "sha256-7H32pfr0g68XP5B48VUY99e6fbd7rhH6fEnCKNXWEkU=";
> +    urls = [
> +      "https://fontlibrary.org/assets/downloads/u001/3ea00b3c0c8fa6ce4373e5766fafd651/u001.zip"
> +      "https://toastal.in.th/u001/u001.zip"

You could use the wayback machine as a fallback mirror:

```suggestion
      "https://web.archive.org/web/20220830085803/https://fontlibrary.org/assets/downloads/u001/3ea00b3c0c8fa6ce4373e5766fafd651/u001.zip"
```
