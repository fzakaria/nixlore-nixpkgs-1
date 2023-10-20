From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Fri, 20 Oct 2023 09:19:40 +0000
Message-ID: <261848.rc1366712374@nixpkgs.nixlore.dev>
In-Reply-To: <261848.rc1366176843@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev> <261848.rc1366176843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#discussion_r1366712374
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -50,4 +50,33 @@ rec {
> [...]
>          lib.generators.toPretty {} val}";
>  
> +  /* Specialized `assertMsg` for checking if every one of `vals` is one of the elements
> +     of the list `xs`. Useful for checking lists of supported attributes.
> +
> +     Example:
> +       let sslLibraries = [ "libressl" "bearssl" ];
> +       in assertOneOf "sslLibraries" sslLibraries [ "openssl" "bearssl" ]

yeah that’s what they call a copy & paste error in the biz :P
