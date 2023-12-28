From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: opengl -> impure-drivers.opengl
Date: Thu, 28 Dec 2023 16:54:33 +0000
Message-ID: <276558.c1871341486@nixpkgs.nixlore.dev>
In-Reply-To: <276558@nixpkgs.nixlore.dev>
References: <276558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276558#issuecomment-1871341486
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had much time to work on it and that likely won't change until April.

The main point I've been stuck on is that I wanted to build a better pattern to select packages that require multiple bitnesses. For example, right now we have this ugly `package` `package32` pattern where you must set two options to change anything and it's possible to set those to different things (other than bitness) or forget to set one.

I've tried a few different things and for now the best I've come up with is building a "package selector" type which is a function from `attrset -> drv` that takes `pkgs` as an argument and returns a single package. In the implementation, you'd simply call it with the relevant package set.

Again, I haven't spent as much time on this as I had hoped.
