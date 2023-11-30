From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.dtrace: fix build
Date: Thu, 30 Nov 2023 04:31:30 +0000
Message-ID: <271079.c1833091605@nixpkgs.nixlore.dev>
In-Reply-To: <271079@nixpkgs.nixlore.dev>
References: <271079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271079#issuecomment-1833091605
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know, I haven't tested the binary, as I don't really want to disable SIP on my machine. Thanks for the info.

the output of `dtruss df -h`  using the nixpkgs version and the macos version:
[macos.dtrace.txt](https://github.com/NixOS/nixpkgs/files/13508294/macos.dtrace.txt)
[nixpkgs.dtrace.txt](https://github.com/NixOS/nixpkgs/files/13508295/nixpkgs.dtrace.txt)

the nixpkgs version outputs 14k lines of debugging info, then like 25 lines at the end of the actual  trace.

the native macos version outputs 93 lines of pure trace. so nixpkgs one is missing almost 3/4 of the data.

this actually does better than i remember but still seems broken to me.

[edit] run on a x64 Monterey vm.
