From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Tue, 30 Jul 2024 07:47:16 +0000
Message-ID: <330897.rc1696486912@nixpkgs.nixlore.dev>
In-Reply-To: <330897.rc1696470374@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.rc1696470374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1696486912
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
> @@ -16,34 +17,34 @@
> [...]
>  
>    wafConfigureFlags = [
> -    "--boost-includes=${boost179.dev}/include"
> -    "--boost-libs=${boost179.out}/lib"
> -    "--with-tests"
> +    "--boost-includes=${boost.dev}/include"
> +    "--boost-libs=${boost.out}/lib"
> +    # "--with-tests" # fatal error: boost/test/unit_test.hpp: No such file or directory

Unfortunately devs managing the upstream are known to do releases once in a while and their tests are half broken. This has been the case for the last few years, so I don't have much faith in them fixing them. I tried to keep as many tests as possible that would work, but now they don't even compile correctly.
