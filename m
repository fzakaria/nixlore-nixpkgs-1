From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: GC race condition with --build-host
Date: Sat, 14 Dec 2024 18:09:40 +0000
Message-ID: <365225.c2543232173@nixpkgs.nixlore.dev>
In-Reply-To: <365225@nixpkgs.nixlore.dev>
References: <365225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365225#issuecomment-2543232173
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I think that there is also a race condition when nixos-rebuild-ng copies to and from the remote host... I am not sure if that one is really fixable, I think that it would require to create a gc root on the remote host before the copy operation. That might be something that sould be implemented in `nix copy`, if possible? I am not sure...

I reported the other ones because they print warnings...
