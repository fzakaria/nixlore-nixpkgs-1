From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: use fetchCargoVendor
Date: Wed, 11 Dec 2024 21:17:19 +0000
Message-ID: <364037.rc1881015898@nixpkgs.nixlore.dev>
In-Reply-To: <364037.patch.bd0052c6b404@nixpkgs.nixlore.dev>
References: <364037@nixpkgs.nixlore.dev> <364037.patch.bd0052c6b404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364037#discussion_r1881015898
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -42,14 +42,10 @@ let
> [...]
> -    outputHashes = {
> -      "linkcheck-0.4.1" = "sha256-S93J1cDzMlzDjcvz/WABmv8CEC6x78E+f7nzhsN7NkE=";
> -      "percent-encoding-iri-2.2.0" = "sha256-kCBeS1PNExyJd4jWfDfctxq6iTdAq69jtxFQgCCQ8kQ=";
> -    };
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit pname version src;
> +    hash = "sha256-4V75+jS250XfUH6B4VBxtL2t308nyKzhDoq86kq6rp4=";
>    };

my understanding from looking at the docs last week was that this could be written as follow:
```
useFetchCargoVendor = true;
cargoHash = "sha256-4V75+jS250XfUH6B4VBxtL2t308nyKzhDoq86kq6rp4";
```

I don't have a hard preference, either get rid of the lock file which is a pain to update, if someone knows if there's a canonical/preferred way please chime in.
