From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sun, 08 Jun 2025 20:57:42 +0000
Message-ID: <412589.c2954273092@nixpkgs.nixlore.dev>
In-Reply-To: <412589@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#issuecomment-2954273092
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could indeed strip out the files that are not required to make it run. But we would need to find out the minimum required files... and I personally do not have any knowledge in the Javascript ecosystem.

```
❯ nix-build -A prettier
/nix/store/862s3n6ax7b84syggc56w84l2dxkwzga-prettier-3.5.3
❯ ll ./result/
dr-xr-xr-x    - root  1 jan  1970 bin
.r--r--r-- 7,4k root  1 jan  1970 doc.d.ts
.r--r--r--  54k root  1 jan  1970 doc.js
.r--r--r--  50k root  1 jan  1970 doc.mjs
.r--r--r--  37k root  1 jan  1970 index.cjs
.r--r--r--  27k root  1 jan  1970 index.d.ts
.r--r--r-- 744k root  1 jan  1970 index.mjs
dr-xr-xr-x    - root  1 jan  1970 internal
.r--r--r-- 1,1k root  1 jan  1970 LICENSE
.r--r--r-- 6,3k root  1 jan  1970 package.json
dr-xr-xr-x    - root  1 jan  1970 plugins
.r--r--r-- 3,9k root  1 jan  1970 README.md
.r--r--r-- 1,4k root  1 jan  1970 standalone.d.ts
.r--r--r--  82k root  1 jan  1970 standalone.js
.r--r--r--  82k root  1 jan  1970 standalone.mjs
.r--r--r-- 208k root  1 jan  1970 THIRD-PARTY-NOTICES.md
```
