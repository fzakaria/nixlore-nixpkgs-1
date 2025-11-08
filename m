From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-horizon-client: Can't see yubikey piv
Date: Sat, 08 Nov 2025 00:42:38 +0000
Message-ID: <417330.c3505493954@nixpkgs.nixlore.dev>
In-Reply-To: <417330@nixpkgs.nixlore.dev>
References: <417330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417330#issuecomment-3505493954
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that the [derivation](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/om/omnissa-horizon-client/package.nix) for `omnissa-horizon-client` _does_ inject OpenSC to Omnissa, but the logs (first line of output of `omnissa-horizon-client`) indicate an error:

```
Could not open module /usr/lib/omnissa/horizon/pkcs11/libopenscpkcs11.so: /usr/lib/omnissa/libcrypto.so.3: version `OPENSSL_3.4.0' not found (required by /usr/lib/omnissa/horizon/pkcs11/libopenscpkcs11.so)
Loaded 0 modules from /usr/lib/omnissa/horizon/pkcs11
```

Two fixes I can think of:
- Delete Omnissa's bundled `libcrypto`, as the derivation already deletes their `libstdc++`, and add a dependency on openssl. But maybe we _want_ Omnissa's crypto which may be different than OpenSSL.
- Use OpenSC built against a 3.0.x version of OpenSSL. I'm not sure the best way to do that.

I don't have time to test these right now, but I'm putting those vibes into the universe.
