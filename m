From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: replace tls cert/key options and allow removing settings from rendered main.cf
Date: Wed, 11 Jun 2025 22:55:10 +0000
Message-ID: <413427.rc2141235281@nixpkgs.nixlore.dev>
In-Reply-To: <413427.rc2140637812@nixpkgs.nixlore.dev>
References: <413427@nixpkgs.nixlore.dev> <413427.rc2140637812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413427#discussion_r2141235281
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postfix.nix b/nixos/tests/postfix.nix
> @@ -14,8 +14,10 @@ import ./make-test-python.nix {
>          enableSubmission = true;
>          enableSubmissions = true;
>          tlsTrustedAuthorities = "${certs.ca.cert}";
> -        sslCert = "${certs.${domain}.cert}";
> -        sslKey = "${certs.${domain}.key}";
> +        config.smtpd_tls_chain_files = [
> +          "${certs.${domain}.key}"
> +          "${certs.${domain}.cert}"

The option type is currently `listOf str`, but `listOf path` also works, if that's what you're asking. I just wonder if that is useful, given that the contents would inevitably land in the store.
