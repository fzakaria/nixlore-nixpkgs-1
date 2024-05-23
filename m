From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: init at 2.90-beta.1
Date: Thu, 23 May 2024 10:17:17 +0000
Message-ID: <310194.c2126742220@nixpkgs.nixlore.dev>
In-Reply-To: <310194@nixpkgs.nixlore.dev>
References: <310194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310194#issuecomment-2126742220
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> misc = nixosTests.misc.lix.passthru.override { nixPackage = self; };

What does it do? It does not eval for me:

```
$ nix build -f. lix.tests
error: attribute 'passthru' missing
       at pkgs/tools/package-management/lix/common.nix:260:16:
          259|       tests = {
          260|         misc = nixosTests.misc.lix.passthru.override { nixPackage = self; };
             |                ^
          261|       };
```

Does it try to refer the package definition itself?
