From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix broken darwin build
Date: Wed, 10 Jul 2024 12:36:45 +0000
Message-ID: <325615.c2220403676@nixpkgs.nixlore.dev>
In-Reply-To: <325615@nixpkgs.nixlore.dev>
References: <325615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325615#issuecomment-2220403676
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siriobalmelli that is not what I meant - I wanted to keep rocksdb_6_23 unchanged and instead add version check to patches in the main package.

Something like

`patches = lib.optionals (lib.versionAtLeast "7.x" version && enableLiburing) [ ./foo ];`

where 7.x is the version where liburing support appears for the first time
