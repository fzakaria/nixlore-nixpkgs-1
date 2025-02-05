From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libjaylink: 0.3.1 -> 0.4
Date: Wed, 05 Feb 2025 06:03:40 +0000
Message-ID: <379195.rc1942291771@nixpkgs.nixlore.dev>
In-Reply-To: <379195.patch.f6e033330aea@nixpkgs.nixlore.dev>
References: <379195@nixpkgs.nixlore.dev> <379195.patch.f6e033330aea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379195#discussion_r1942291771
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postInstall = ''
> -    install -Dm644 contrib/99-libjaylink.rules $out/lib/udev/rules.d/libjaylink.rules
> +    install -Dm644 contrib/60-libjaylink.rules $out/lib/udev/rules.d/libjaylink.rules

Unrelated to this PR, but why do we remove the udev rule ordering? If it uses any TAG+="uaccess" it must be run before rule 73-seat-late.rule (from memory).
