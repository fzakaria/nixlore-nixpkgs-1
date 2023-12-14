From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Thu, 14 Dec 2023 15:30:18 +0000
Message-ID: <273740.rc1426879434@nixpkgs.nixlore.dev>
In-Reply-To: <273740.rc1426835191@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.rc1426835191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1426879434
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25336,6 +25338,8 @@ with pkgs;
>      harfbuzz = harfbuzzFull;
>    };
>  
> +  tectonic-with-biber = callPackage ../tools/typesetting/tectonic/wrapper.nix { };

I am not sure about this, because biber is popular but not _that_ popular (unfortunately most journals still use bibtex). So it would be simpler to default to the bare-bone `tectonic` package, for people that do not need biber. But if you really think we should make the biber-wrapped tectonic as the default, I am also okay with that!
