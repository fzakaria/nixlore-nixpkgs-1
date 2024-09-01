From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Sun, 01 Sep 2024 10:47:36 +0000
Message-ID: <334638.rc1740062145@nixpkgs.nixlore.dev>
In-Reply-To: <334638.rc1719140829@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev> <334638.rc1719140829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#discussion_r1740062145
X-GitHub-Login: jtrees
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

Just FYI. There are now CVEs:

- [CVE-2024-45191](https://nvd.nist.gov/vuln/detail/CVE-2024-45191) - AES implementation is vulnerable to cache-timing attacks
- [CVE-2024-45192](https://nvd.nist.gov/vuln/detail/CVE-2024-45192) - Base64 implementation used for decoding sensitive data has a timing side-channel
- [CVE-2024-45193](https://nvd.nist.gov/vuln/detail/CVE-2024-45193) - Ed25519 signatures are malleable

— Source: [Matrix Foundation blog](https://matrix.org/blog/2024/08/libolm-deprecation/)
