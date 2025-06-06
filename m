From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebangs` fails for paths located in `/nix/store` on sandboxed Darwin
Date: Fri, 06 Jun 2025 07:18:26 +0000
Message-ID: <343576.c2948332122@nixpkgs.nixlore.dev>
In-Reply-To: <343576@nixpkgs.nixlore.dev>
References: <343576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343576#issuecomment-2948332122
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just verified, a sandboxed build on linux can create random files and directories under /nix/store.
This is why `sed -i` works on linux but not on macos

This inconsistency is unfortunate, and it would be nice if it could be fixed long term by making the sandboxes more similar.
But I think, introducing the restriction of not writing to `/nix/store/` in the linux sandbox would not make sense, as that would make nix incompatible with old versions of nixpkgs.

The simplest way for now is probably just fixing the setup-hook
