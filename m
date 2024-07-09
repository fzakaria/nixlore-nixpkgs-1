From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix broken darwin build
Date: Tue, 09 Jul 2024 01:24:10 +0000
Message-ID: <325615.c2216020192@nixpkgs.nixlore.dev>
In-Reply-To: <325615@nixpkgs.nixlore.dev>
References: <325615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325615#issuecomment-2216020192
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  rocksdb_6_23 = rocksdb.overrideAttrs rec {
    pname = "rocksdb";
    version = "6.23.3";
    src = fetchFromGitHub {
      owner = "facebook";
      repo = pname;
      rev = "v${version}";
     hash = "sha256-SsDqhjdCdtIGNlsMj5kfiuS3zSGwcxi4KV71d95h7yk=";
   };
   # NOTE: Patch fails because file doesn't exist in this version.
   patches = [];
  };
```
Rocksdb didn't have that file in 6.23.3 https://github.com/facebook/rocksdb/tree/v6.23.3/cmake/modules

That will also fix blockbook. Rippled isn't showing up in these for everyone testing with Darwin, but 6.23.3 should be broken on linux too and would break that package since it's a dependency.
