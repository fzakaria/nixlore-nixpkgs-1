From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lockfiles bloat the Nixpkgs tarball
Date: Wed, 13 Nov 2024 16:12:52 +0000
Message-ID: <327064.c2474073160@nixpkgs.nixlore.dev>
In-Reply-To: <327064@nixpkgs.nixlore.dev>
References: <327064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327064#issuecomment-2474073160
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would then keep a copy of nixpkgs with its compressed artifacts in the store, alongside a bunch of decompressed lock files cached to the store with no gcroot, just to save a few kilobytes over the wire. The decompression could in cppnix also require pausing eval like IFD currently does. 

It makes more sense for me to switch the releases.nixos.org tarballs to use ztsd and discourage using github tarballs
