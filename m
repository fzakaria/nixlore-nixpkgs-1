From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pypdfium2: Fix incorrect hash
Date: Fri, 31 Jan 2025 01:11:09 +0000
Message-ID: <378156.c2626067595@nixpkgs.nixlore.dev>
In-Reply-To: <378156@nixpkgs.nixlore.dev>
References: <378156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378156#issuecomment-2626067595
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that we're not fetching from a fixed commit. It has nothing to do with different platforms.

Actually, that's probably not quite it. I assume that the archive is generated on the fly and contains some timestamp, thus the hashes obtained at different times are different. Use either `fetchzip` or `fetchgit`. Both of those recursively hash the content of the tarball rather than the file itself.
