From: "krovuxdev" <krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouch: 0.5.1 -> 0.6.1
Date: Sat, 19 Apr 2025 05:07:55 +0000
Message-ID: <399938.rc2051391440@nixpkgs.nixlore.dev>
In-Reply-To: <399938.rc2051375639@nixpkgs.nixlore.dev>
References: <399938@nixpkgs.nixlore.dev> <399938.rc2051375639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399938#discussion_r2051391440
X-GitHub-Login: krovuxdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
> @@ -5,43 +5,48 @@
> [...]
>  
>    buildFeatures = [ "zstd/pkg-config" ];
>  
> -  preCheck = ''
> -    substituteInPlace tests/ui.rs \
> -      --replace 'format!(r"/private{path}")' 'path.to_string()'
> -  '';
> +  LIBCLANG_PATH="${libclang.lib}/lib";

@yzx9 What do you mean? If you're referring to the removed lines, it's probably because the code between [0.5.1](https://github.com/ouch-org/ouch/blob/796a03a41d1412dbd0f1cf973ca88c59a4614cc8/tests/ui.rs#L43-L54) -> [0.6.0](https://github.com/ouch-org/ouch/blob/739dfa9507d4c0d913e5b0203da0cecb4ce58bdc/tests/ui.rs#L40-L46)  changed, and `substituteInPlace` is no longer needed.
