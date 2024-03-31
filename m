From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sun, 31 Mar 2024 16:46:41 +0000
Message-ID: <294641.c2028819719@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2028819719
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use [security.wrappers](https://search.nixos.org/options?channel=unstable&show=security.wrappers&from=0&size=50&sort=relevance&type=packages&query=security.wrappers) to add `CAP_SYS_ADMIN` to a binary (like the module does). 

But again, just trying to understand if it is a packaging problem, a module problem, or other. The difference between what the module does and what your linked configuration does is running `sunshine` as root -- the module runs it as a user (either with or without `CAP_SYS_ADMIN`), which is necessary in many configurations and, in fact, is what upstream does by default (runs as `systemd` user unit). If you have the same issue just running `sunshine &`  with `CAP_SYS_ADMIN` as a user without the PR, then it points to a problem not with this PR. Unfortunately not sure how much help I can be debugging this -- hardware encoding works fine on AMD as a user for what it's worth -- happy to help think about it but am not currently able to reproduce on any system I have.
