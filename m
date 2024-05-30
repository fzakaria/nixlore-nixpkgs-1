From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leanify: Add simple check
Date: Thu, 30 May 2024 20:44:54 +0000
Message-ID: <315981.rc1621409463@nixpkgs.nixlore.dev>
In-Reply-To: <315981.rc1621408690@nixpkgs.nixlore.dev>
References: <315981@nixpkgs.nixlore.dev> <315981.rc1621408690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315981#discussion_r1621409463
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/leanify/default.nix b/pkgs/tools/misc/leanify/default.nix
> @@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
>  
> +  doCheck = true;
> +
> +  checkPhase = "./leanify 2> /dev/null || test $? = 1";

P.S.: A testVersion is preferrable
