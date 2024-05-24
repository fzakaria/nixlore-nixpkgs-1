From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Fri, 24 May 2024 11:27:05 +0000
Message-ID: <314248.rc1613319963@nixpkgs.nixlore.dev>
In-Reply-To: <314248.rc1613247434@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.rc1613247434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1613319963
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix b/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  unpackPhase = "true";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    cp ${jawiki} $out/jawiki-all-titles-in-ns0.gz

Now that I think about it, I made every dictionary a derivation so it can be updated easily with auto-update scripts, but there is no easy way to update this automatically. So maybe it is better to add it to merge-ut-dictionaries.
