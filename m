From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: systemd hardening in NixOS
Date: Sat, 01 Feb 2025 20:29:25 +0000
Message-ID: <377827.c2629100664@nixpkgs.nixlore.dev>
In-Reply-To: <377827@nixpkgs.nixlore.dev>
References: <377827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-2629100664
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
if you intend to push a large scale effort to generalize systemd hardening, can we agree on some guidelines like discouraging SystemCallFilter ? it is very very error prone. A quick search suggests it has caused countless issues:
- https://github.com/NixOS/nixpkgs/issues/273929
- https://github.com/NixOS/nixpkgs/issues/249120
- https://github.com/NixOS/nixpkgs/issues/207824
- https://github.com/NixOS/nixpkgs/issues/205702
- https://github.com/NixOS/nixpkgs/issues/199778
- https://github.com/NixOS/nixpkgs/issues/164615
- https://github.com/NixOS/nixpkgs/issues/181573
- https://github.com/NixOS/nixpkgs/issues/197443
- https://github.com/NixOS/nixpkgs/issues/74849
- https://github.com/NixOS/nixpkgs/issues/199234
- https://github.com/NixOS/nixpkgs/issues/345602


https://github.com/NixOS/nixpkgs/issues/197443 is interesting: the value of SystemCallFilter was correct until a go update, and it broke. It seems very challenging to determine the correct value for SystemCallFilter.

There may be other frequently problematic options, but I mostly noticed this with systemcallfilter.
