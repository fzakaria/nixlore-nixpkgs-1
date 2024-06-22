From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/binfmt: Add support for using statically-linked QEMU (continuation of #160802)
Date: Sat, 22 Jun 2024 03:05:00 +0000
Message-ID: <300070.c2183729963@nixpkgs.nixlore.dev>
In-Reply-To: <300070@nixpkgs.nixlore.dev>
References: <300070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300070#issuecomment-2183729963
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I have a significantly cleaned up version of the changes to qemu in #314998, maybe that's easier to merge? (Should have mentioned it here sooner.)

But if you do go for this PR, note: 
1. the find-aio patch isn't necessary (aio is required for disk emulation only(?))
2. the indirect dependency on static perl can be avoided (texinfo is required for docs only)
3. using `callPackage` as is in `all-packages` isn't a good idea ([see comment](https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1624602896))
4. what's pkg-info ([see comment](https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1624605823))?

(Alternatively, there's also the option of having qemu-user as a completely separate package, like [so](https://github.com/jcaesar/sysflake/blob/master/pkgs/qemu-user.nix).)
