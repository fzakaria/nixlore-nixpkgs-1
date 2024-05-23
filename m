From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu on Darwin unexpectedly depends on zig as runtime input
Date: Thu, 23 May 2024 09:02:35 +0000
Message-ID: <299680.c2126596436@nixpkgs.nixlore.dev>
In-Reply-To: <299680@nixpkgs.nixlore.dev>
References: <299680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299680#issuecomment-2126596436
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zig compiles and links against its own libcs (stubs on glibc case) which might be the reason, the references has to be nuked from the binaries
https://github.com/Cloudef/zig2nix/blob/b4ad6db38dfa47b262a1459f652950c095263d4b/src/package.nix#L94
