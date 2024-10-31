From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kontroll: 1.0.1 -> 1.0.3
Date: Thu, 31 Oct 2024 08:06:55 +0000
Message-ID: <348518.rc1824041571@nixpkgs.nixlore.dev>
In-Reply-To: <348518.rc1823225583@nixpkgs.nixlore.dev>
References: <348518@nixpkgs.nixlore.dev> <348518.rc1823225583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348518#discussion_r1824041571
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kontroll/package.nix b/pkgs/by-name/ko/kontroll/package.nix
> @@ -1,25 +1,47 @@
> [...]
> +
> +  # Needed for compiling the examples
> +  checkInputs = lib.optionals stdenv.isDarwin (
> +    with darwin.apple_sdk.frameworks;
> +    [
> +      Foundation
> +      AppKit
> +      Vision

I see. Then I'm wondering why ofborg has trouble:
```
       error: undefined variable 'Vision'

       at /ofborg/checkout/3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-0/pkgs/by-name/ko/kontroll/package.nix:39:7:

           38|       AppKit
           39|       Vision
             |       ^
           40|       AVFoundation
```
