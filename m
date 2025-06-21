From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter_2_80: remove gcc13 usage
Date: Sat, 21 Jun 2025 12:07:32 +0000
Message-ID: <418658.rc2160019617@nixpkgs.nixlore.dev>
In-Reply-To: <418658.patch.334ad35f8109@nixpkgs.nixlore.dev>
References: <418658@nixpkgs.nixlore.dev> <418658.patch.334ad35f8109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418658#discussion_r2160019617
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix b/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
> @@ -17,7 +18,7 @@
>    file included in the tarball
>  */
>  
> -gcc13Stdenv.mkDerivation {
> +(withCFlags [ "-std=gnu90" ] stdenv).mkDerivation {

```suggestion
stdenv.mkDerivation {
```

Just add `env.NIX_CFLAGS_COMPILE = " -std=gnu90"`
