From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxManualConfig: keep *.dtsi in dev output
Date: Thu, 13 Feb 2025 09:06:45 +0000
Message-ID: <379794.c2655955331@nixpkgs.nixlore.dev>
In-Reply-To: <379794@nixpkgs.nixlore.dev>
References: <379794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379794#issuecomment-2655955331
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 

Two reason for not using kernel.src.
1. src may be either tarball or directory, if src is a tarball then ${kernel.src}/arch/$linuxArch/boot/dts is not a directory.
2. kernel src are often patched, if patches including modifying *.dtsi files, then  ${kernel.src} is not the correct source.

Finaly, we have to do unpack/patch/install jobs to make a source package including *.dtsi files.
Which is exactly what should the linux^dev package do.
