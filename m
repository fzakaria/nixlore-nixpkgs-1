From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] squeak: migrate to by-name, use finalAttrs, inline let bindings
Date: Wed, 02 Dec 2026 14:47:13 +0000
Message-ID: <591381.rc4771360646@nixpkgs.nixlore.dev>
In-Reply-To: <591381.patch.e3f360c37e70@nixpkgs.nixlore.dev>
References: <591381@nixpkgs.nixlore.dev> <591381.patch.e3f360c37e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591381#discussion_r4771360646
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202144713.z-BgH2wP3QQurZY6007RXMS0U8R8s9XJaJcz59SGuOM@z>

> diff --git a/pkgs/by-name/sq/squeak/package.nix b/pkgs/by-name/sq/squeak/package.nix
> @@ -30,74 +30,69 @@
> [...]
>    squeakVmCommitHash ? null,
>    squeakVmCommitHashHash ? null,
> +  squeakVmHash ? null,
>    squeakVmVersion ? null,
>  }@args:
> -
>  let
> -  inherit (builtins) elemAt toString;

why remove the `inherit`? it makes stuff much less verbose IMO
