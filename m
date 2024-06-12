From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tint2: minor fixes
Date: Wed, 12 Jun 2024 21:28:43 +0000
Message-ID: <315367.c2163932686@nixpkgs.nixlore.dev>
In-Reply-To: <315367@nixpkgs.nixlore.dev>
References: <315367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315367#issuecomment-2163932686
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following message
```
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
```
from the build log is due to [an issue of CMake incorrectly reporting pkg-config dependencies and can be safely ignored](https://github.com/NixOS/nixpkgs/issues/284596#issuecomment-1913688552).

The `pcre` dependence can be removed from the build input list.

I would keep only the commit that fixes the `substituteInPlace` call.
