From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: roboto
Date: Mon, 24 Feb 2025 02:45:05 +0000
Message-ID: <384579.c2677326541@nixpkgs.nixlore.dev>
In-Reply-To: <384579@nixpkgs.nixlore.dev>
References: <384579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384579#issuecomment-2677326541
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like just doing `ttx --no-recalc-timestamp $fontname.xml -o $fontname.ttf` in the package fixes this, from local testing

( for some reason, ttx uses the mtime of the file when generating the timestamp, https://github.com/fonttools/fonttools/blob/b86a36fa46383947330f309121ec1b0feaf391ab/Lib/fontTools/ttx.py#L329 )
