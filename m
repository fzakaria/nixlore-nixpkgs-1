From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange: add missing script dependencies
Date: Tue, 03 Dec 2024 11:12:36 +0000
Message-ID: <359602.rc1867526511@nixpkgs.nixlore.dev>
In-Reply-To: <359602.patch.2cc0985f29da@nixpkgs.nixlore.dev>
References: <359602@nixpkgs.nixlore.dev> <359602.patch.2cc0985f29da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359602#discussion_r1867526511
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
> @@ -90,6 +92,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      taler-config \
> +      taler-exchange-helper-measure-test-{form,oauth} \
> +      taler-exchange-helper-converter-oauth2-test-full_name \
> +      taler-exchange-kyc-aml-pep-trigger.sh \
> +      taler-exchange-kyc-kycaid-converter.sh \
> +      taler-exchange-kyc-oauth2-{challenger,nda,test-converter}.sh \
> +      taler-exchange-kyc-persona-converter.sh \
> +      taler-unified-setup.sh \

This one seems to require a whole lot of other things at runtime (`donau-httpd`, `libeufin-cli`, `taler-merchant-httpd`)...

Is it a test file, or something needed at runtiome? It seems to be some sort of bootstrap/coordinator script, and it's inside the `test` directory [upstream](https://git.taler.net/exchange.git/tree/src/testing/taler-unified-setup.sh) -- perhaps we shouldn't be putting it in `$out/bin`? As it is, it's not going to work.
