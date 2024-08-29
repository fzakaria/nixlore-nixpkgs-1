From: "DUOLabs333" <DUOLabs333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `curl` to retrieve a HTTPS url that requires a self-signed certificate fails on macOS
Date: Thu, 29 Aug 2024 18:10:33 +0000
Message-ID: <337982.c2318538638@nixpkgs.nixlore.dev>
In-Reply-To: <337982@nixpkgs.nixlore.dev>
References: <337982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337982#issuecomment-2318538638
X-GitHub-Login: DUOLabs333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got around this issue by exporting the keychains in Keychain to a single PEM-encoded PEM file, and exporting the path to `NIX_SSL_CERT_FILE` and `GIT_SSL_CAINFO` (since git uses libcurl, at least by default):
```
rm ${keychainPath}; export PATH="${builtins.getEnv "PATH" }:$PATH"; security list-keychains | xargs -I{} sh -c 'security find-certificate -a -p "{}" >> ${keychainPath}; cat ${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt >> ${keychainPath}'
```
Adjust as needed.
