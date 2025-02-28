From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 28 Feb 2025 14:27:29 +0000
Message-ID: <385143.c2690781755@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2690781755
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A browser is another bad example like most graphical programs. Especially QT stuff super easily breaks mixing versions. Similar things for hardware accelerated things.

IIUC, these aren't true overlays that use the main Nixpkgs' dependencies; the packages bring their own closure with dependencies from the Nixpkgs version in which they were packaged. It'd have to be a runtime problem. I have a home-manager that's ahead of NixOS, and it seems to work fine.

Hardware acceleration is known to cause problems, but isn't that mostly a Nix-on-other-Linux problem? On NixOS I believe this is mostly solved with the `/run` symlinks.

Anyway, I might just be lucky or misinformed or something, and it's good to err on the side of caution. Feel free to use simpler examples, e.g. just "basic CLI tools"
