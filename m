From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skalibs: fix cross
Date: Wed, 08 Nov 2023 12:03:18 +0000
Message-ID: <266253.rc1386511489@nixpkgs.nixlore.dev>
In-Reply-To: <266253.patch.ad91b28cd92b@nixpkgs.nixlore.dev>
References: <266253@nixpkgs.nixlore.dev> <266253.patch.ad91b28cd92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266253#discussion_r1386511489
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/skalibs/default.nix b/pkgs/development/skaware-packages/skalibs/default.nix
> @@ -21,6 +25,17 @@ buildPackage {
>      # Empty the default path, which would be "/usr/bin:bin".
>      # It would be set when PATH is empty. This hurts hermeticity.
>      "--with-default-path="
> +
> +  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

skalibs only considers it to be cross compilation if the triples differ.  It'll happily run the tests if they match, even if the cross configure flags are set.

```suggestion
  ] ++ lib.optionals (stdenv.buildPlatform.config != stdenv.hostPlatform.config) [
```
