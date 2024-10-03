From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 20:42:51 +0000
Message-ID: <346043.rc1786823090@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786089382@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786089382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786823090
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
> @@ -0,0 +1,90 @@
> [...]
> +      else if attrsFixed.noBootstrap or false then
> +        stdenv
> +      else
> +        bootstrapStdenv;
> +  in
> +  stdenv'.mkDerivation (
> +    lib.flip lib.extends attrs' (
> +      self: super:

I see both used quite a bit. I’m used to `self` and `super` from working on the stdenv.
