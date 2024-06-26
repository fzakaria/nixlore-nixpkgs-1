From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 17:28:01 +0000
Message-ID: <322388.rc1655271136@nixpkgs.nixlore.dev>
In-Reply-To: <322388.rc1654731079@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev> <322388.rc1654731079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#discussion_r1655271136
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -683,14 +765,19 @@ in
>              nixSupport.cc-ldflags = [ "-lSystem" ];
>            });
>  
> +          tools = super.llvmPackages.tools.extend (selfTools: superTools: {
> +            # Disable checks in the first build of LLVM, which requires Python 3 and take a lot of time.

I’ll rephrase for clarity.
