From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: Allow overriding dependencies
Date: Sun, 16 Jun 2024 14:53:13 +0000
Message-ID: <320261.c2171697699@nixpkgs.nixlore.dev>
In-Reply-To: <320261@nixpkgs.nixlore.dev>
References: <320261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320261#issuecomment-2171697699
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can this be accomplished with a named attribute set argument?
```nix
{ ninja, foo, bar, ...} @args:
[...]
libclang callPackage ../common/clang (args // { });
```
? i'm not sure but would be nice to not have to manually keep the union of all llvmPackges_xx.xxx args in llvm/default.nix
