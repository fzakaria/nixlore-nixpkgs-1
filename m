From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: use patched util-linuxMinimal
Date: Sat, 31 May 2025 06:17:42 +0000
Message-ID: <407810.c2924454807@nixpkgs.nixlore.dev>
In-Reply-To: <407810@nixpkgs.nixlore.dev>
References: <407810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407810#issuecomment-2924454807
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 727809f534ff37bb5e4486084a7125b04a175373 causes the following eval failures:

```
$ nix-instantiate -A k3s.tests
error:
       … while evaluating the attribute 'recurseForDerivations'

       … while selecting an attribute
         at pkgs/applications/networking/cluster/k3s/builder.nix:487:36:
          486|         in
          487|         lib.mapAttrs (name: value: nixosTests.k3s.${name}.${k3s_version}) nixosTests.k3s;
             |                                    ^
          488|       tests = passthru.mkTests k3sVersion;

       error: expected a set but found a Boolean: true
```
