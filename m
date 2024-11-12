From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luarocks-packages-updater` script is flaky
Date: Tue, 12 Nov 2024 14:21:30 +0000
Message-ID: <339236.c2470667356@nixpkgs.nixlore.dev>
In-Reply-To: <339236@nixpkgs.nixlore.dev>
References: <339236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2470667356
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p openssl

[nix-shell:~]$ openssl s_client -connect www.inf.puc-rio.br:443
Connecting to 139.82.16.205
CONNECTED(00000003)
depth=0 CN=www.inf.puc-rio.br
verify error:num=20:unable to get local issuer certificate
verify return:1
depth=0 CN=www.inf.puc-rio.br
verify error:num=21:unable to verify the first certificate
verify return:1
depth=0 CN=www.inf.puc-rio.br
verify return:1
```

They appear to be missing the leaf->intermediate chain, so we can't chain it back to the root store. wget doesn't implement AIA chasing so we can't resolve the certificate.

Note that on MacOS the system wget uses Secure Transport, which _does_ implement AIA chasing.
