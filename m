From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qscintilla
Date: Fri, 21 Feb 2025 15:12:33 +0000
Message-ID: <383588.c2674811904@nixpkgs.nixlore.dev>
In-Reply-To: <383588@nixpkgs.nixlore.dev>
References: <383588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383588#issuecomment-2674811904
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks just like the dangling symlink because we generate a Darwin `.dylib` and there is a link created that expects `.so`. Should be an easy fix, if buildPythonPackage isn't a pain to work with. 

EDIT: actually, was even simpler... one of the derivations hard coded the extension. https://github.com/NixOS/nixpkgs/blob/6ba8f8709d836b2188491a8a71990369199ee090/pkgs/development/libraries/qscintilla/default.nix#L36
