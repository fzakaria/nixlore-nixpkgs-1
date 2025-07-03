From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: Provide libpcap.so.0.8 symlink for compatibility with debian software
Date: Thu, 03 Jul 2025 16:01:53 +0000
Message-ID: <416540.c3032805178@nixpkgs.nixlore.dev>
In-Reply-To: <416540@nixpkgs.nixlore.dev>
References: <416540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416540#issuecomment-3032805178
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not blocking this but I'm also not merging. I'm not convinced that this is the correct solution. If only one package which isn't even yet in nixpkgs is the problem, that package should be patched instead of the library.

Fedora is not shipping libpcap.so.0.8 anymore (https://www.rpmfind.net/linux/RPM/fedora/42/x86_64/l/libpcap-1.10.5-2.fc42.i686.html). Looking at Debian (https://tracker.debian.org/pkg/libpcap), they actually include 0.8 in the package name for some reason. I don't think we should copy legacy cruft of other distributions if we don't need it. Why do we need to be compatible to Debian?
