From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4{,d,v}: upgrade, use GitHub as a mirror
Date: Wed, 23 Oct 2024 01:46:20 +0000
Message-ID: <350557.c2430629031@nixpkgs.nixlore.dev>
In-Reply-To: <350557@nixpkgs.nixlore.dev>
References: <350557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350557#issuecomment-2430629031
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On AUR it looks like they just use the upstream url and I imagine it's currently broken since the hash is out of date:

https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=p4v

They also have:
```
# Perforce Software (Package Signing) <support+packaging@perforce.com>
# validpgpkeys=('7123CB760FF18869'
#               'E58131C0AEA7B082C6DC4C937123CB760FF18869')
```
Signature + version test would make it pretty hard for someone to bring in a malicious blob, but on the ftp there only seem to be signatures for some specific binaries, and not for the archives we use.

I went looking, and I couldn't find anything that I prefer to archive.org.  It's also pretty widely used in nixpkgs for this purpose.

Caching `unfreeRedistributable` would help, but that's not currently happening.  I'm not sure what the store is there.
