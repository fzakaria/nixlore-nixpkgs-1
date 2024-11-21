From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript-10.04.0
Date: Thu, 21 Nov 2024 18:04:01 +0000
Message-ID: <355377.c2491924739@nixpkgs.nixlore.dev>
In-Reply-To: <355377@nixpkgs.nixlore.dev>
References: <355377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2491924739
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was an error in the `install_name_tool` that was not setting the correct load path for `libgs.10.dylib` is was using `libgs.dylid.10.04` and because of that it had no effects.

https://github.com/NixOS/nixpkgs/pull/357951 fixes that for me, my `gs` is now working.
