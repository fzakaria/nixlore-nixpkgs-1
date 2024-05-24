From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Fri, 24 May 2024 11:06:26 +0000
Message-ID: <314248.rc1613299041@nixpkgs.nixlore.dev>
In-Reply-To: <314248.rc1613257502@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.rc1613257502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1613299041
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6855,6 +6855,17 @@ with pkgs;
>  
>      mozc = callPackage ../tools/inputmethods/ibus-engines/ibus-mozc { };
>  
> +    mozc-ut = callPackage ../tools/inputmethods/ibus-engines/ibus-mozc { dictionaries = [

I'm unsure if it is a good design, but I wanted to show that dictionaries should be explicitly added and keep them out of the mozc derivation.
Further, I think it may be better if merge-ut-dictionaries were a function that takes some dictionaries and outputs a file. I wasn't quite sure where to put something like that in the by-name directory. Is there a place to put a file like that?
