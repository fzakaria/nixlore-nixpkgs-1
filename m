From: "tranquillity-codes" <tranquillity-codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Fri, 16 Aug 2024 00:12:55 +0000
Message-ID: <334638.rc1719140829@nixpkgs.nixlore.dev>
In-Reply-To: <334638.patch.e4767b472758@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev> <334638.patch.e4767b472758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#discussion_r1719140829
X-GitHub-Login: tranquillity-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
> @@ -27,5 +27,43 @@ stdenv.mkDerivation rec {
> [...]
> +      * The libolm deprecation notice:
> +        <https://gitlab.matrix.org/matrix-org/olm/-/blob/6d4b5b07887821a95b144091c8497d09d377f985/README.md#important-libolm-is-now-deprecated>
> +
> +      * The warning from the cryptography code used by libolm:
> +        <https://gitlab.matrix.org/matrix-org/olm/-/blob/6d4b5b07887821a95b144091c8497d09d377f985/lib/crypto-algorithms/README.md>
> +
> +      * The blog post disclosing the details of the known vulnerabilities:
> +        <https://soatok.blog/2024/08/14/security-issues-in-matrixs-olm-library/>

I would recommend against linking soatok's FUD campaign blog post. The author's motivation is to "make the Matrix evangelists shut up", not to inform the public about vulnerabilities. Thus, they use manipulative tactics [which they have used in the past](https://gist.github.com/soatok/8aef6f67fec9c702f510ee24d19ef92b) to overblow the impact of the vulnerabilities. Additionally, they further [fail to do basic research](https://mastodon.mtrnord.blog/@mtrnord/112961067747252090) w.r.t. the client coverage. All clients that I know of that are actively worked on are in various stages of being migrated to vodozemac. Vodozemac bindings for various languages are being worked on (including C, C++, Python...) and improved.

As an aside, libolm has been known to be deprecated for as long as I am involved with Matrix (it only really takes a basic look at the repo to tell). New clients do not utilize libolm for this reason.

EDIT: Soatok took down their gist, here's a webarchive link https://web.archive.org/web/20240815171614/https://gist.github.com/soatok/8aef6f67fec9c702f510ee24d19ef92b
