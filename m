From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Fri, 29 Mar 2024 22:55:48 +0000
Message-ID: <300028.c2027804997@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027804997
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Early bootstrap packages like `xz` generally avoid regenerating missing `configure` to avoid pulling in more packages into the early build closure. For a few reasons:
- circular dependencies become harder to untangle: `autoreconf` needs `perl`, `gettext` and possibly other `.m4` providers
- build times to get `stdenv` increase due to extra build-time depends
