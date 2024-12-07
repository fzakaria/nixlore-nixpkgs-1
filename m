From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: 24.3 -> 24.5
Date: Sat, 07 Dec 2024 02:58:05 +0000
Message-ID: <360130.c2524826920@nixpkgs.nixlore.dev>
In-Reply-To: <360130@nixpkgs.nixlore.dev>
References: <360130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360130#issuecomment-2524826920
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I evaluated trying to use `par2cmdline-turbo` from nixpkgs, but the modifications nzbget made are fairly substantial, including introducing cmake for building and producing libraries as part of the output not built by upstream `par2cmdline-turbo`. Additionally, the [cmake build introduced by nzbget](https://github.com/nzbgetcom/par2cmdline-turbo/blob/aa0db7d8c78b3bd55779b299e39e95778e0f85f9/CMakeLists.txt#L122) installs to `${CMAKE_BINARY_DIR}`, not the system, so we'd also have to patch that in order for those libraries to be produced as part of the closure.

Ultimately, the simple change here to fetch the vendored `par2cmdline-turbo` sources from nzbget's fork and put them where the upstream build expects them to be seemed to be the most understandable and sustainable option -- anything else would require fairly intrusive patching and maintenance.
