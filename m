From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: squid
Date: Mon, 10 Feb 2025 14:47:47 +0000
Message-ID: <380914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380914
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

$ NIXPKGS_ALLOW_INSECURE=1 nix shell --impure github:nixos/nixpkgs?ref=nixos-unstable#squid

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

There's just no such job on Hydra.

### Relevant log output
```console
error: hash mismatch in fixed-output derivation '/nix/store/52fn51mxzfd6z3gj561rfkwkp6z466fv-squid-6.13.tar.xz.drv':
         specified: sha256-Iy4FZ5RszAEVZTw8GPAeg/LZzEnEPZ3q2LMZrws1rVI=
            got:    sha256-NbkPmWOI13om4u5RyvXW5dtg5msEAtVHc2ogdAoAVaE=
error: 1 dependencies of derivation '/nix/store/m5w40wrnzc1vv3z682ljpiapl16bwwi4-squid-6.13.drv' failed to build
```
### Additional context

It has been a week and they haven't upload the tarball on their own site yet...I suggest just download from GitHub release.

Overlay
```text
final: prev: {
  squid = prev.squid.overrideAttrs (old: {
    src = prev.fetchurl {
      url = "https://github.com/squid-cache/squid/releases/download/SQUID_6_13/squid-6.13.tar.xz";
      hash = "sha256-Iy4FZ5RszAEVZTw8GPAeg/LZzEnEPZ3q2LMZrws1rVI=";
    };
}
```
```text
$ curl -vvL http://www.squid-cache.org/Versions/v6/squid-6.13.tar.xz
22:29:45.551536 [0-0] * [SETUP] added
22:29:45.551578 [0-0] *   Trying <proxy>:3128...
22:29:45.551867 [0-0] * Connected to <proxy> port 3128
22:29:45.552017 [0-0] * using HTTP/1.x
22:29:45.552195 [0-0] > GET http://www.squid-cache.org/Versions/v6/squid-6.13.tar.xz HTTP/1.1
22:29:45.552195 [0-0] > Host: www.squid-cache.org
22:29:45.552195 [0-0] > User-Agent: curl/8.11.1
22:29:45.552195 [0-0] > Accept: */*
22:29:45.552195 [0-0] > Proxy-Connection: Keep-Alive
22:29:45.552195 [0-0] > 
22:29:45.552467 [0-0] * Request completely sent off
22:29:45.977614 [0-0] < HTTP/1.1 302 Found
22:29:45.977701 [0-0] < Date: Mon, 10 Feb 2025 14:29:45 GMT
22:29:45.977751 [0-0] < Server: Apache/2.4.41 (Ubuntu)
22:29:45.977791 [0-0] < Content-Security-Policy: default-src 'self'; font-src *;img-src * data:; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline'; frame-ancestors 'none';
22:29:45.977833 [0-0] < Location: https://www.squid-cache.org/Versions/
22:29:45.977880 [0-0] < Content-Length: 306
22:29:45.977924 [0-0] < Content-Type: text/html; charset=iso-8859-1
22:29:45.977971 [0-0] < Cache-Status: <proxy>;detail=no-cache
22:29:45.978019 [0-0] < Via: 1.1 <proxy> (squid)
22:29:45.978063 [0-0] < Connection: keep-alive
22:29:45.978112 [0-0] * Ignoring the response-body
22:29:45.978160 [0-0] * setting size while ignoring
22:29:45.978203 [0-0] < 
22:29:45.978260 [0-0] * Connection #0 to host <proxy> left intact
22:29:45.978316 [0-0] * Clear auth, redirects to port from 80 to 443
22:29:45.978362 [0-0] * Issue another request to this URL: 'https://www.squid-cache.org/Versions/'
22:29:45.978806 [0-1] * Hostname <proxy> was found in DNS cache
22:29:45.978847 [0-1] * [HTTPS-CONNECT] added
22:29:45.978888 [0-1] * [HTTPS-CONNECT] connect, init
22:29:45.978927 [0-1] * [HTTPS-CONNECT] connect, check h21
22:29:45.979007 [0-1] *   Trying <proxy>:3128...
22:29:45.979091 [0-1] * [HTTPS-CONNECT] connect -> 0, done=0
22:29:45.979135 [0-1] * [HTTPS-CONNECT] adjust_pollset -> 1 socks
22:29:45.979416 [0-1] * [HTTPS-CONNECT] connect, check h21
22:29:45.979689 [0-1] * CONNECT tunnel: HTTP/1.1 negotiated
22:29:45.979949 [0-1] * allocate connect buffer
22:29:45.980208 [0-1] * Establish HTTP proxy tunnel to www.squid-cache.org:443
22:29:45.980381 [0-1] > CONNECT www.squid-cache.org:443 HTTP/1.1
22:29:45.980381 [0-1] > Host: www.squid-cache.org:443
22:29:45.980381 [0-1] > User-Agent: curl/8.11.1
22:29:45.980381 [0-1] > Proxy-Connection: Keep-Alive
22:29:45.980381 [0-1] > 
22:29:45.980574 [0-1] * [HTTPS-CONNECT] connect -> 0, done=0
22:29:45.980616 [0-1] * [HTTPS-CONNECT] adjust_pollset -> 1 socks
22:29:46.174044 [0-1] * [HTTPS-CONNECT] connect, check h21
22:29:46.174424 [0-1] < HTTP/1.1 200 Connection established
22:29:46.174725 [0-1] < 
22:29:46.174935 [0-1] * CONNECT phase completed
22:29:46.174975 [0-1] * CONNECT tunnel established, response 200
22:29:46.177388 [0-1] * ALPN: curl offers h2,http/1.1
22:29:46.177532 [0-1] * TLSv1.3 (OUT), TLS handshake, Client hello (1):
22:29:46.196284 [0-1] * [HTTPS-CONNECT] connect -> 0, done=0
22:29:46.196451 [0-1] * [HTTPS-CONNECT] adjust_pollset -> 1 socks
22:29:46.381764 [0-1] * [HTTPS-CONNECT] connect, check h21
22:29:46.382137 [0-1] * TLSv1.3 (IN), TLS handshake, Server hello (2):
22:29:46.383250 [0-1] * TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
22:29:46.383333 [0-1] * TLSv1.3 (IN), TLS handshake, Certificate (11):
22:29:46.384373 [0-1] * TLSv1.3 (IN), TLS handshake, CERT verify (15):
22:29:46.384939 [0-1] * TLSv1.3 (IN), TLS handshake, Finished (20):
22:29:46.385302 [0-1] * TLSv1.3 (OUT), TLS change cipher, Change cipher spec (1):
22:29:46.385645 [0-1] * TLSv1.3 (OUT), TLS handshake, Finished (20):
22:29:46.386044 [0-1] * SSL connection using TLSv1.3 / TLS_AES_256_GCM_SHA384 / x25519 / RSASSA-PSS
22:29:46.386346 [0-1] * ALPN: server accepted http/1.1
22:29:46.386642 [0-1] * Server certificate:
22:29:46.386936 [0-1] *  subject: CN=master.squid-cache.org
22:29:46.387098 [0-1] *  start date: Feb  9 05:48:39 2025 GMT
22:29:46.387231 [0-1] *  expire date: May 10 05:48:38 2025 GMT
22:29:46.387258 [0-1] *  subjectAltName: host "www.squid-cache.org" matched cert's "www.squid-cache.org"
22:29:46.387283 [0-1] *  issuer: C=US; O=Let's Encrypt; CN=R11
22:29:46.387305 [0-1] *  SSL certificate verify ok.
22:29:46.387334 [0-1] *   Certificate level 0: Public key type RSA (4096/152 Bits/secBits), signed using sha256WithRSAEncryption
22:29:46.387357 [0-1] *   Certificate level 1: Public key type RSA (2048/112 Bits/secBits), signed using sha256WithRSAEncryption
22:29:46.387379 [0-1] *   Certificate level 2: Public key type RSA (4096/152 Bits/secBits), signed using sha256WithRSAEncryption
22:29:46.387404 [0-1] * [HTTPS-CONNECT] connect+handshake h21: 408ms, 1st data: 195ms
22:29:46.387426 [0-1] * [HTTPS-CONNECT] connect -> 0, done=1
22:29:46.387509 [0-1] * Connected to <proxy> port 3128
22:29:46.387531 [0-1] * using HTTP/1.x
22:29:46.387583 [0-1] > GET /Versions/ HTTP/1.1
22:29:46.387583 [0-1] > Host: www.squid-cache.org
22:29:46.387583 [0-1] > User-Agent: curl/8.11.1
22:29:46.387583 [0-1] > Accept: */*
22:29:46.387583 [0-1] > 
22:29:46.387893 [0-1] * Request completely sent off
22:29:46.579501 [0-1] * TLSv1.3 (IN), TLS handshake, Newsession Ticket (4):
22:29:46.579878 [0-1] * TLSv1.3 (IN), TLS handshake, Newsession Ticket (4):
22:29:46.581732 [0-1] < HTTP/1.1 200 OK
22:29:46.581888 [0-1] < Date: Mon, 10 Feb 2025 14:29:46 GMT
22:29:46.582029 [0-1] < Server: Apache/2.4.41 (Ubuntu)
22:29:46.582166 [0-1] < Content-Security-Policy: default-src 'self'; font-src *;img-src * data:; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline'; frame-ancestors 'none';
22:29:46.582305 [0-1] < Last-Modified: Thu, 09 Jan 2025 23:09:34 GMT
22:29:46.582442 [0-1] < ETag: "16d105e46a8622694e3b77d1f969fb54"
22:29:46.582599 [0-1] < Vary: Accept-Encoding
22:29:46.582703 [0-1] < Transfer-Encoding: chunked
22:29:46.582726 [0-1] < Content-Type: text/html; charset=UTF-8
22:29:46.582748 [0-1] < 
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01//EN" "http://www.w3.org/TR/html4/strict.dtd">
<!--
Design by Free CSS Templates
http://www.freecsstemplates.org
Released for free under a Creative Commons Attribution 2.5 License
-->
<html>
<head>
<meta http-equiv="content-type" content="text/html; charset=utf-8">
<title>squid : Optimising Web Delivery</title>
<meta name="keywords" content="">
<meta name="description" content="">
<link href="/default.css" rel="stylesheet" type="text/css">
</head>
<body>
<div id="header">
        <div id="logo">
                <h1><a href="/"><span>squid-</span>cache.org</a></h1>
                <h2>Optimising Web Delivery</h2>
        </div>
        <div id="menu">
                <ul>
                        <li class="first"><a href="/Doc/" accesskey="1" title="">Docs</a></li>
                        <li><a href="/Versions/" accesskey="2" title="">Download</a></li>
                        <li><a href="/Foundation/donate.dyn" accesskey="3" title="">Donate</a></li>
                        <li><a href="/Support/" accesskey="4" title="">Support</a></li>
                        <li><a href="/Intro/" accesskey="5" title="">About</a></li>
                        <li><a href="/Support/contact.dyn" accesskey="6" title="">Contact</a></li>
                        <li><a href="http://www.cafepress.com/squidproxy" accesskey="7" title="" onclick="javascript: window.open(this.href); return false;">Shop</a></li>
                        <li><a href="http://squidproxy.wordpress.com/" accesskey="8" title="Squid Proxy Blog" onclick="javascript: window.open(this.href); return false;">Blog</a></li>
                </ul>
        </div>
</div>
<div id="splash"><img src="/Images/img4.jpg" alt="" style="width: 877px; height: 140px;"></div>
<div id="content">
        <div id="colOne">


<h2 style="text-align: center;">Getting Squid</h2>

<h3 style="text-align: center;">Source Code</h3>

<p>These allow you to customize your Squid installation when you compile it.</p>

<p>After downloading,refer to <a href="https://wiki.squid-cache.org/SquidFaq/CompilingSquid">Compiling
Squid</a> for assistance with compiling the source code.</p>

<p>If you are a developer, or want to closely track the source code, repository and rolling release
services are outlined in the <a href="https://wiki.squid-cache.org/DeveloperResources">Developer Resources</a>.</p>


<b>Squid sources are released through <a href="https://www.github.com/">GitHub</a>. Please refer to the
<a href="https://github.com/squid-cache/squid/releases">Releases</a> Page to find all released versions.</b>
<p></p>

*snip*

</div>
</body>
</html>
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 24.11 (Vicuna), 24.11.20250206.f5a32fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/5bni29qxcvbqygs8asgzd7gf5vvrs6ay-source`

### Notify maintainers

@Chaostheorie
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380914
