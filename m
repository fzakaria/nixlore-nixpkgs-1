From: "krovuxdev" <krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouch: 0.5.1 -> 0.6.1
Date: Mon, 21 Apr 2025 07:13:23 +0000
Message-ID: <399938.rc2052059386@nixpkgs.nixlore.dev>
In-Reply-To: <399938.rc2051896973@nixpkgs.nixlore.dev>
References: <399938@nixpkgs.nixlore.dev> <399938.rc2051896973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399938#discussion_r2052059386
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
> +  LIBCLANG_PATH = "${libclang.lib}/lib";

Oops, I hadn't read it. I will try it now. thanks :)
