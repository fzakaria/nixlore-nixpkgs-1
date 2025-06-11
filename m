From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: replace tls cert/key options and allow removing settings from rendered main.cf
Date: Wed, 11 Jun 2025 16:37:42 +0000
Message-ID: <413427.rc2140637812@nixpkgs.nixlore.dev>
In-Reply-To: <413427.patch.3cb8d47c1ae9@nixpkgs.nixlore.dev>
References: <413427@nixpkgs.nixlore.dev> <413427.patch.3cb8d47c1ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413427#discussion_r2140637812
X-GitHub-Login: alyssais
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

Do these need to be quoted?
