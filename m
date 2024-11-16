From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchsvn: unable to verify valid SSL certificate
Date: Sat, 16 Nov 2024 19:11:57 +0000
Message-ID: <356541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356541
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`fetchsvn` is failing to verify a recent Let's Encrypt certificate when other tools succeed.

## Steps To Reproduce
```console
$ nix-build --quiet --no-build-output --expr 'with import <nixpkgs> { }; fetchsvn { url = "https://josm.openstreetmap.de/osmsvn/applications/editors/josm/"; }'
error: builder for '/nix/store/gp21x0f83wgdlww5ahf398m83jjil6ng-josm-rHEAD.drv' failed with exit code 1;
       last 3 log lines:
       > exporting https://josm.openstreetmap.de/osmsvn/applications/editors/josm/ (rHEAD) into /nix/store/6h9mk9jw6ra87v2pzad89xzbj3ymwbg8-josm-rHEAD
       > svn: E170013: Unable to connect to a repository at URL 'https://josm.openstreetmap.de/osmsvn/applications/editors/josm'
       > svn: E230001: Server SSL certificate verification failed: certificate has expired, issuer is not trusted
       For full logs, run 'nix-store -l /nix/store/gp21x0f83wgdlww5ahf398m83jjil6ng-josm-rHEAD.drv'.
```
Certificate details
```console
$ nix-shell --packages 'openssl' --run "</dev/null openssl s_client -servername 'josm.openstreetmap.de' -connect 'josm.openstreetmap.de:443' | openssl x509 -noout -text"
depth=2 C = US, O = Internet Security Research Group, CN = ISRG Root X1
verify return:1
depth=1 C = US, O = Let's Encrypt, CN = R11
verify return:1
depth=0 CN = josm.openstreetmap.de
verify return:1
DONE
Certificate:
    Data:
        Version: 3 (0x2)
        Serial Number:
            03:65:9d:8a:25:56:1a:e2:02:6d:54:ff:34:b5:aa:8c:39:c8
        Signature Algorithm: sha256WithRSAEncryption
        Issuer: C = US, O = Let's Encrypt, CN = R11
        Validity
            Not Before: Sep 19 03:46:41 2024 GMT
            Not After : Dec 18 03:46:40 2024 GMT
        Subject: CN = josm.openstreetmap.de
        Subject Public Key Info:
            Public Key Algorithm: rsaEncryption
                Public-Key: (4096 bit)
                Modulus:
                    00:a7:86:6f:2a:d1:78:d9:23:76:b9:b6:80:9c:75:
                    b5:b2:44:1f:1a:7e:b9:00:e4:dd:e9:c4:43:48:77:
                    3a:8d:b6:94:d4:3c:1d:5c:bb:32:be:6d:4d:f7:60:
                    f0:24:27:54:f6:e0:89:1f:1c:3b:47:df:fc:5d:4d:
                    4c:b1:9b:67:ce:0f:81:c7:8f:6a:36:84:69:70:64:
                    da:a6:67:7c:d4:3c:a6:a9:1f:4d:d4:ce:a3:0d:c5:
                    aa:c9:e3:3e:55:65:62:a1:d2:ae:43:ed:20:e5:85:
                    4b:43:6a:36:78:26:fc:e4:79:80:37:f0:43:1e:d7:
                    79:8f:ca:44:bd:ca:8e:85:91:86:b5:61:1c:60:ea:
                    03:78:b9:ff:70:f8:6f:04:d5:19:67:eb:ab:ea:16:
                    c0:41:0c:e0:28:fe:a7:9e:92:4a:e8:4d:e7:4a:a4:
                    8f:2b:dc:30:63:4b:2c:38:60:62:a8:51:12:e5:0b:
                    46:d4:03:2d:38:25:2f:8d:76:a6:a1:92:01:f2:8c:
                    e6:af:0a:1d:b9:e8:e6:16:c1:08:a3:90:5c:3b:77:
                    ce:81:12:af:82:cc:52:de:ba:49:59:51:42:43:5b:
                    09:9a:89:20:88:f7:21:32:45:5e:f0:9a:b8:8c:d6:
                    33:70:4c:c9:8b:b2:0c:8d:c9:5a:97:20:8c:68:46:
                    40:6f:19:b5:d5:46:42:86:d1:5f:41:ff:7f:a0:f9:
                    8a:2c:1f:e8:21:8f:85:c6:f3:31:54:49:72:9d:0e:
                    39:e2:ac:1f:5d:ec:13:17:49:9d:cb:c6:e3:c5:81:
                    d9:ab:b1:b8:ad:ef:c8:2d:90:e9:45:b8:37:09:61:
                    79:c0:8b:ab:6f:99:88:09:60:b5:93:2b:7a:70:62:
                    61:55:c5:1a:c0:58:70:e2:36:6e:1d:90:fd:23:9e:
                    0c:65:9e:dd:46:b0:a7:11:4c:d4:b9:67:37:6c:8f:
                    ad:fa:85:5e:f0:0d:8c:12:70:aa:63:ad:30:0c:39:
                    a1:94:12:20:76:e1:e4:aa:f8:e8:28:4d:67:7c:47:
                    92:44:a9:d1:67:34:41:51:c0:5a:95:e0:ad:24:d2:
                    a4:a0:74:aa:c1:d9:ec:ef:83:1c:22:a2:25:36:4d:
                    fe:9f:e0:53:39:fa:07:dd:a1:83:40:f1:da:f9:b4:
                    29:af:3c:a1:bb:3c:a5:3f:c1:30:f9:4a:cd:cb:8a:
                    58:b3:90:30:7b:7e:ea:07:ef:59:55:f9:8d:d3:66:
                    94:b8:4a:40:de:d1:bc:2d:e7:fa:8d:ff:10:2f:eb:
                    92:b1:c9:60:21:e1:ee:45:cd:86:9c:c9:5e:a0:6f:
                    77:53:98:13:12:ac:ee:29:9c:98:46:bf:c5:3b:bd:
                    8d:d7:87
                Exponent: 65537 (0x10001)
        X509v3 extensions:
            X509v3 Key Usage: critical
                Digital Signature, Key Encipherment
            X509v3 Extended Key Usage: 
                TLS Web Server Authentication, TLS Web Client Authentication
            X509v3 Basic Constraints: critical
                CA:FALSE
            X509v3 Subject Key Identifier: 
                8A:04:34:FC:61:23:EA:DC:5B:29:1C:C8:0E:C7:B4:99:90:DD:FE:E2
            X509v3 Authority Key Identifier: 
                C5:CF:46:A4:EA:F4:C3:C0:7A:6C:95:C4:2D:B0:5E:92:2F:26:E3:B9
            Authority Information Access: 
                OCSP - URI:http://r11.o.lencr.org
                CA Issuers - URI:http://r11.i.lencr.org/
            X509v3 Subject Alternative Name: 
                DNS:josm.openstreetmap.de
            X509v3 Certificate Policies: 
                Policy: 2.23.140.1.2.1
            CT Precertificate SCTs: 
                Signed Certificate Timestamp:
                    Version   : v1 (0x0)
                    Log ID    : 48:B0:E3:6B:DA:A6:47:34:0F:E5:6A:02:FA:9D:30:EB:
                                1C:52:01:CB:56:DD:2C:81:D9:BB:BF:AB:39:D8:84:73
                    Timestamp : Sep 19 04:45:11.122 2024 GMT
                    Extensions: none
                    Signature : ecdsa-with-SHA256
                                30:45:02:20:6D:54:F7:FB:F2:F2:FD:4F:F9:6B:37:94:
                                7E:AA:F4:52:D9:A7:97:92:D3:47:F8:C3:85:24:A1:37:
                                84:DD:BD:64:02:21:00:F3:D5:72:2F:6D:E5:95:F9:25:
                                3C:DC:2D:63:8B:B2:DF:47:87:A4:1A:EA:83:54:68:B0:
                                FD:75:2F:3A:88:00:C6
                Signed Certificate Timestamp:
                    Version   : v1 (0x0)
                    Log ID    : 76:FF:88:3F:0A:B6:FB:95:51:C2:61:CC:F5:87:BA:34:
                                B4:A4:CD:BB:29:DC:68:42:0A:9F:E6:67:4C:5A:3A:74
                    Timestamp : Sep 19 04:45:11.150 2024 GMT
                    Extensions: none
                    Signature : ecdsa-with-SHA256
                                30:44:02:20:77:3A:A5:78:FE:FE:5A:4B:96:A6:8A:DD:
                                86:47:6F:19:65:AA:81:31:05:6D:DE:0E:47:67:6F:77:
                                C7:52:39:18:02:20:67:02:1C:EC:FC:80:A4:D8:D3:31:
                                BD:E0:78:47:0F:B2:34:23:04:35:45:4A:14:0B:67:3F:
                                19:E1:69:DC:2D:C8
    Signature Algorithm: sha256WithRSAEncryption
    Signature Value:
        57:47:95:c9:e2:d3:9d:32:dd:d9:56:11:7a:5b:b3:55:f5:5b:
        a9:e6:a5:e2:6c:53:70:7a:f1:71:39:43:4a:f9:76:d3:52:45:
        6d:24:c0:a2:ce:4f:93:36:3d:9e:f6:da:10:1a:f9:a8:01:71:
        f4:2a:82:1b:bf:be:2c:90:4b:b1:1d:c3:1b:d5:79:a1:5b:0c:
        9b:e3:f7:67:92:93:0c:20:cb:1e:4f:ee:e8:5d:fd:4c:64:70:
        5c:34:73:7b:2c:04:0b:f5:26:3c:ff:24:d1:73:37:99:03:07:
        60:1c:53:31:c3:06:5b:e2:8a:09:37:cf:eb:95:ae:41:39:7c:
        fb:dd:6f:0e:c5:17:d4:f5:6a:ad:aa:ca:9a:7f:6a:57:cb:56:
        a2:3c:17:5b:ff:f2:ea:82:84:dd:ee:80:50:d9:c6:e6:4c:4c:
        d7:14:b7:2c:db:05:f1:75:38:4e:84:c6:38:57:06:9b:27:b5:
        fe:a9:77:a0:6c:74:c1:02:18:a9:ab:ee:48:33:8b:f7:4b:7d:
        5b:b6:bc:15:58:cf:4e:37:cc:b7:bb:35:46:f4:ea:37:e1:51:
        9c:9b:00:57:5b:b2:28:56:73:3c:90:db:55:46:0a:76:5e:42:
        0d:f3:7e:fb:2d:c2:ef:cf:c7:c3:29:f0:91:f3:be:21:fd:8f:
        ad:16:7f:cc
```
## Expected behavior

`fetchurl` succeeds
```console
$ nix-build --quiet --no-build-output --expr 'with import <nixpkgs> { }; fetchurl { url = "https://josm.openstreetmap.de/osmsvn/applications/editors/josm/"; }'
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
error: hash mismatch in fixed-output derivation '/nix/store/3vhyd9z7vkxzzsgysjr2lmcmfjwb6s6s-josm.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-DzspU18K8Lgalg9EWw2AxaA9Lmtu1Za3EF3u+nO9syk=
```
Subversion succeeds
```console
$ nix-shell --packages 'subversion' --run 'svn list https://josm.openstreetmap.de/osmsvn/applications/editors/josm/'
dist/
i18n/
mvt/
oldplugins/
plugins/
```
cURL succeeds
```console
$ curl --silent --show-error 'https://josm.openstreetmap.de/osmsvn/applications/editors/josm/'
<html><head><title>osmsvn - Revision 36353: /applications/editors/josm</title></head>
<body>
 <h2>osmsvn - Revision 36353: /applications/editors/josm</h2>
 <ul>
  <li><a href="../">..</a></li>
  <li><a href="dist/">dist/</a></li>
  <li><a href="i18n/">i18n/</a></li>
  <li><a href="mvt/">mvt/</a></li>
  <li><a href="oldplugins/">oldplugins/</a></li>
  <li><a href="plugins/">plugins/</a></li>
 </ul>
 <hr noshade><em>Powered by <a href="http://subversion.apache.org/">Apache Subversion</a> version 1.14.1 (r1886195).</em>
</body></html>
```
## Additional context

This is [affecting](https://github.com/NixOS/nixpkgs/pull/346511#issuecomment-2395372486) `pkgs.josm`, which has been switched to a Git mirror as a workaround, and my own [`buildJosmPlugin`](https://codeberg.org/AndrewKvalheim/configuration/src/commit/8dfd941ee79668e62d5c2e1c3336ed4ca078cddd/packages/buildJosmPlugin.nix#L32-L37), for which no alternative source is available.

Let's Encrypt certificates [recently changed](https://letsencrypt.org/2023/07/10/cross-sign-expiration/), though I’m not familiar enough with how all this works to identify where the problem is.

## Metadata
```console
$ nix-shell --packages 'nix-info' --run 'nix-info --markdown'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.05 (Uakari), 24.05.6565.689fed12a013`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nix-math, nixos-24.05, nixos-hardware, nixseparatedebuginfod"`
 - channels(ak): `"community-vscode-extensions, home-manager-23.11.tar.gz, nix-colors, rust-overlay, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

> If in doubt, check `git blame` for whoever last touched something.

@philiptaron @tjni

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356541
