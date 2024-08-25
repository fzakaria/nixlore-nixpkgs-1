From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: louvre
Date: Sun, 25 Aug 2024 13:45:07 +0000
Message-ID: <337191.c2308850795@nixpkgs.nixlore.dev>
In-Reply-To: <337191@nixpkgs.nixlore.dev>
References: <337191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337191#issuecomment-2308850795
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

louvre builds for me on master branch.

If this is a compositor using the louvre library, you need to add libdrm to your build inputs/link against it. Its pkg-config manifest sets the correct include directories.

pkgconf already handles this correctly by including Requires.private in the include path it generates which libdrm is specified as fwiw (see also https://github.com/pkgconf/pkgconf/issues/352 which is this exact situation) so #334195 is related here and would make this better.

EDIT: Actually, I'm pretty sure you can just use pkgconf already for your package only. What am I talking about
