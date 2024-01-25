From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl does not use the system CA store on darwin
Date: Thu, 25 Jan 2024 15:44:15 +0000
Message-ID: <283793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283793
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Curl does not use the system CA store (MacOS keychain) on darwin. This makes it difficult to use in devshells on machines where system certificates are automatically provisioned to access internal websites  (e.g. a company machine accessing intranet). Using `--ca-native` has no effect. The system and homebrew curl packages don't have this issue.

It's possible that this is due to openssl and not curl, but it's hard to say.

I looked at homebrew's curl and openssl build recipes and nothing stands out. Both curl packages are built with `--without-ca-bundle --without-ca-path --with-ca-fallback`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install a custom CA to the system certificate store (MacOS keychain)
2. Start a https webserver signed with the custom CA
3. Access the website using nix's `curl`
4. Curl returns `curl: (35) OpenSSL/3.0.12: error:16000069:STORE routines::unregistered scheme`

### Expected behavior
Curl should return the website content.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

- Not using home-manager or nix-darwin. This is pure MacOS + Nix flake devshells.
```
curl 8.4.0 (aarch64-apple-darwin22.6.0) libcurl/8.4.0 OpenSSL/3.0.12 zlib/1.3 brotli/1.1.0 zstd/1.5.5 libidn2/2.3.4 libssh2/1.11.0 nghttp2/1.57.0
Release-Date: 2023-10-11
Protocols: dict file ftp ftps gopher gophers http https imap imaps mqtt pop3 pop3s rtsp scp sftp smb smbs smtp smtps telnet tftp
Features: alt-svc AsynchDNS brotli GSS-API HSTS HTTP2 HTTPS-proxy IDN IPv6 Kerberos Largefile libz NTLM SPNEGO SSL threadsafe TLS-SRP UnixSockets zstd
```
### Notify maintainers

@thillux

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/nvkl490q89rl2wdnpx96nxj6awxln4m2-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283793
