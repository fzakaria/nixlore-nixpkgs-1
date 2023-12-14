From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Thu, 14 Dec 2023 14:58:24 +0000
Message-ID: <273740.rc1426835191@nixpkgs.nixlore.dev>
In-Reply-To: <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1426835191
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25336,6 +25338,8 @@ with pkgs;
>      harfbuzz = harfbuzzFull;
>    };
>  
> +  tectonic-with-biber = callPackage ../tools/typesetting/tectonic/wrapper.nix { };

I still tend towards editing the regular `tectonic` expression, such that `tectonic.unwrapped` is the unwrapped tectonic, and `tectonic` is wrapped with `biber-for-tectonic`, using `symlinkJoin`...
