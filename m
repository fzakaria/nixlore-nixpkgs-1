From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix broken darwin build
Date: Tue, 09 Jul 2024 05:04:20 +0000
Message-ID: <325615.c2216530669@nixpkgs.nixlore.dev>
In-Reply-To: <325615@nixpkgs.nixlore.dev>
References: <325615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325615#issuecomment-2216530669
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`patches = []` is not a good fix because it nukes all other patches added possibly later

the good way how to fix it is to add condition on version and thus try to patch only the versions where we know the file exists.
