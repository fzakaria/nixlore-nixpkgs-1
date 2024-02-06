From: "BarthV" <BarthV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow cacert to output something else than OpenSSL-specific PEM variant
Date: Tue, 06 Feb 2024 10:31:51 +0000
Message-ID: <286722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286722
X-GitHub-Login: BarthV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently `pkgs.cacert` outputs most CA certificates using Openssl specific PEM format :

```
ACCVRAIZ1
-----BEGIN CERTIFICATE-----
...
-----END CERTIFICATE-----

Trusted for:
  - 1.3.6.1.5.5.7.3.1 (RFC5280: serverAuth key usage)
  - 1.3.6.1.5.5.7.3.4 (RFC5280: emailProtection key usage)
-----BEGIN TRUSTED CERTIFICATE-----
...
-----END TRUSTED CERTIFICATE-----

AC RAIZ FNMT-RCM
-----BEGIN CERTIFICATE-----
...
-----END CERTIFICATE-----

Trusted for:
  - 1.3.6.1.5.5.7.3.1 (RFC5280: serverAuth key usage)
-----BEGIN TRUSTED CERTIFICATE-----
...
...

```

Somehow, `BEGIN TRUSTED CERTIFICATE` format is not well supported by many applications and systems find themselves unable to load the nix CA bundle.

I currently have to split all these certificates from bundle file in post-processing, then apply the following openssl command to rebuild a new CA bundle containing only `BEGIN CERTIFICATE`  certs:

```bash
    ...
    # convert specific openssl x509 to real pem format
    for i in $(ls splitted-cacert-*); do
      openssl x509 -in $i -outform PEM -out $i
    done
    
    # rebuild the final ca-bundle
    cat splitted-cacert-* > $out/ca-bundle.crt
```

### Expected behavior
If needed, I'd like to have the option to ask upstream `cacert` package to **avoid using OpenSSL-specific format and generate a "normal" pem formatted bundleCA (without any additionnal hussle)**

### Notify maintainers
@RaitoBezarius @fpletz

Thanks a lot !

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286722
