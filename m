From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: strongswanNM: system CA certificates are not loaded properly
Date: Sat, 10 May 2025 20:15:27 +0000
Message-ID: <405975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405975
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When configuring the IKEv2 VPN connection through NetworkManager (using the GUI invoked by `nm-applet`), by default the server certificate is left unspecified, and this means that “pre-installed CA certificates are used”.  However, in this case the pre-installed CA certificates are not loaded properly (only the `CN=ACCVRAIZ1, OU=PKIACCV, O=ACCV, C=ES` certificate is loaded), and therefore it's impossible to connect to the IKEv2 VPN server which uses a public CA (like Let's Encrypt) for its server certificate without specifying the CA certificate explicitly.

### Steps to reproduce

1. Configure NixOS so that NetworkManager is used, and the StrongSwan plugin is enabled:
```nix
  networking.networkmanager = {
    enable = true;
    enableStrongSwan = true;
  };
```
2. Using the NetworkManager GUI (e.g., the one which `nm-applet` invokes), add and configure a VPN connection with the IPsec/IKEv2 protocol to a server which uses a public CA for its certificate (and that CA is not `CN=ACCVRAIZ1, OU=PKIACCV, O=ACCV, C=ES`).  When configuring the connection, leave the “Server/Certificate” option untouched, so that the widget shows (None); apparently it's impossible to revert to that state using GUI if a certificate had been selected before.
3. Try to bring the configured VPN connection up.  Observe that the connection attempt fails even though the configuration should be correct.

### Expected behaviour

The VPN connection should succeed, using one of the CA certificates from the system store to verify the server certificate chain.

### Screenshots

_No response_

### Relevant log output

```console
charon-nm[57901]: 08[IKE] local host is behind NAT, sending keep alives
charon-nm[57901]: 08[IKE] sending cert request for "CN=ACCVRAIZ1, OU=PKIACCV, O=ACCV, C=ES"
charon-nm[57901]: 08[IKE] sending cert request for "CN=ACCVRAIZ1, OU=PKIACCV, O=ACCV, C=ES"
charon-nm[57901]: 08[IKE] establishing CHILD_SA ikev2:server.name.removed.for.privacy{1}

charon-nm[57901]: 12[ENC] parsed IKE_AUTH response 1 [ IDr CERT CERT AUTH EAP/REQ/ID ]
charon-nm[57901]: 12[IKE] received end entity cert "CN=server.name.removed.for.privacy"
charon-nm[57901]: 12[IKE] received issuer cert "C=US, O=Let's Encrypt, CN=R11"
charon-nm[57901]: 12[CFG]   using certificate "CN=server.name.removed.for.privacy"
charon-nm[57901]: 12[CFG]   using untrusted intermediate certificate "C=US, O=Let's Encrypt, CN=R11"
charon-nm[57901]: 12[CFG] no issuer certificate found for "C=US, O=Let's Encrypt, CN=R11"
charon-nm[57901]: 12[CFG]   issuer is "C=US, O=Internet Security Research Group, CN=ISRG Root X1"
charon-nm[57901]: 12[IKE] no trusted RSA public key found for 'server.name.removed.for.privacy'
charon-nm[57901]: 12[ENC] generating INFORMATIONAL request 2 [ N(AUTH_FAILED) ]
```

### Additional context

Apparently the problem is that the `strongswanNM` package is configured with:
```
      "--with-nm-ca-dir=/etc/ssl/certs"
```
(That configuration apparently comes from #46397 — maybe it worked back then, but broke after some later changes)

The `/etc/ssl/certs` directory contains two symlinks (`ca-bundle.crt` and `ca-certificates.crt`) which in the end point to the same file from the `nss-cacerts` package, and that file contains multiple certificates with `CERTIFICATE` and `TRUSTED CERTIFICATE` records interleaved.  However, strongswan actually expects to see a directory with each trusted certificate in a separate file; when reading `ca-bundle.crt` and `ca-certificates.crt`, strongswan actually reads only the first certificate from each file (and apparently does not even notice that those certificates are the same, so it then sends two cert requests with the same DN `CN=ACCVRAIZ1, OU=PKIACCV, O=ACCV, C=ES`).

A workaround is possible:
```nix
  systemd.services.NetworkManager.environment = {
    STRONGSWAN_CONF = pkgs.writeTextFile {
      name = "strongswan.conf";
      text = ''
        charon-nm {
          ca_dir = ${pkgs.cacert.unbundled}/etc/ssl/certs
        }
        include ${pkgs.strongswanNM}/etc/strongswan.conf
      '';
    };
  };
```
After adding that configuration, I get this output when turning on the VPN connection:
```
charon-nm[76588]: 08[IKE] local host is behind NAT, sending keep alives
charon-nm[76588]: 08[IKE] sending cert request for "CN=ACCVRAIZ1, OU=PKIACCV, O=ACCV, C=ES"
charon-nm[76588]: 08[IKE] sending cert request for "C=ES, O=FNMT-RCM, OU=AC RAIZ FNMT-RCM"
charon-nm[76588]: 08[IKE] sending cert request for "C=ES, O=FNMT-RCM, OU=Ceres, 55:04:61=VATES-Q2826004J, CN=AC RAIZ FNMT-RCM SERVIDORES SEGUROS"
... lots of certs ...
charon-nm[76588]: 08[IKE] sending cert request for "C=US, O=Internet Security Research Group, CN=ISRG Root X1"
... more certs ...
charon-nm[76588]: 08[IKE] sending cert request for "C=CN, O=iTrusChina Co.,Ltd., CN=vTrus Root CA"
charon-nm[76588]: 08[IKE] establishing CHILD_SA ikev2:server.name.removed.for.privacy{1}
```
and then
```
charon-nm[76588]: 14[ENC] parsed IKE_AUTH response 1 [ IDr CERT CERT AUTH EAP/REQ/ID ]
charon-nm[76588]: 14[IKE] received end entity cert "CN=server.name.removed.for.privacy"
charon-nm[76588]: 14[IKE] received issuer cert "C=US, O=Let's Encrypt, CN=R11"
charon-nm[76588]: 14[CFG]   using certificate "CN=server.name.removed.for.privacy"
charon-nm[76588]: 14[CFG]   using untrusted intermediate certificate "C=US, O=Let's Encrypt, CN=R11"
charon-nm[76588]: 14[CFG]   using trusted ca certificate "C=US, O=Internet Security Research Group, CN=ISRG Root X1"
charon-nm[76588]: 14[CFG] certificate policy 2.23.140.1.2.1 for 'CN=server.name.removed.for.privacy' not allowed by trustchain, ignored
charon-nm[76588]: 14[CFG]   reached self-signed root ca with a path length of 1
charon-nm[76588]: 14[CFG] checking certificate status of "CN=server.name.removed.for.privacy"
charon-nm[76588]: 14[CFG]   requesting ocsp status from 'http://r11.o.lencr.org' ...
charon-nm[76588]: 14[CFG]   ocsp response correctly signed by "C=US, O=Let's Encrypt, CN=R11"
charon-nm[76588]: 14[CFG]   ocsp response is valid: until May 17 14:31:58 2025
charon-nm[76588]: 14[CFG] certificate status is good
charon-nm[76588]: 14[CFG] checking certificate status of "C=US, O=Let's Encrypt, CN=R11"
charon-nm[76588]: 14[CFG]   fetching crl from 'http://x1.c.lencr.org/' ...
charon-nm[76588]: 14[CFG]   using trusted certificate "C=US, O=Internet Security Research Group, CN=ISRG Root X1"
charon-nm[76588]: 14[CFG]   crl correctly signed by "C=US, O=Internet Security Research Group, CN=ISRG Root X1"
charon-nm[76588]: 14[CFG]   crl is valid: until Nov 11 02:59:59 2025
charon-nm[76588]: 14[CFG] certificate status is good
charon-nm[76588]: 14[IKE] authentication of 'server.name.removed.for.privacy' with RSA_EMSA_PKCS1_SHA2_256 successful
```
and the VPN connection succeeds.

However, I'm not sure that `pkgs.cacert.unbundled` is the 100% correct set of certificates which should be used here (e.g., maybe some of those roots should not be trusted for server authentication).  Although apparently the certificate files for email-only roots have the traditional `CERTIFICATE` block omitted and contain only the `TRUSTED CERTIFICATE` block, looks like `charon-nm` still loads such certificates and sends their DNs to the server:
```
charon-nm[76588]: 08[IKE] sending cert request for "C=GB, O=Sectigo Limited, CN=Sectigo Public Email Protection Root E46"
charon-nm[76588]: 08[IKE] sending cert request for "C=GB, O=Sectigo Limited, CN=Sectigo Public Email Protection Root R46"
```
So maybe the `cacert` package should get an output which contains only certificates which are trusted for particular usages (most likely `serverAuth` would be enough, because `clientAuth` with public CAs is not really useful, and `emailProtection` is its own can of worms).  This still leaves the issue of how that set could be customized by a local admin.

Related long-standing issue:
- #8247

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.89, NixOS, 24.11 (Vicuna), 24.11.20250506.1d3aeb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/etc/nix/channels/nixpkgs`


### Notify maintainers

- The `strongswan` package apparently has no maintainers, so I notify just some people who did some meaningful changes recently:
  - @kloenk
  - @NickCao
  - @mweinelt 
- And the `cacert` package maintainers may know something useful:
  - @fpletz
  - @lukegb

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405975
