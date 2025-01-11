From: "docbobo" <docbobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Sat, 11 Jan 2025 15:40:17 +0000
Message-ID: <372184.c2585306327@nixpkgs.nixlore.dev>
In-Reply-To: <372184@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#issuecomment-2585306327
X-GitHub-Login: docbobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to give a quick update: I realized that there is another binary that requires `patchelf/install_name_tool patching`: `maxcso`. While the patching itself is no big deal, I noticed that the binary itself seems to be missing on linux-aarch64. It is present on Darwin and I also believe that it's present on Linux-x86_64 - its presence was probably the reason for the build failure that was observed before.

After some digging and banging my head against the wall, I figured out that this *is* fixed in HEAD by picking up a slightly newer version of `maxcso-js`. According to the commit log, this version fixes "Linux x86 and ARM64".

At this point, the only option to get v3.0.1 consistently running on all platforms is to cherry-pick the updated  `maxcso-js` which I am doing with a patch to `package-lock.json` and `package.json`. When igir gets a newer version in the future, that patch needs to be removed.

In order to ensure future correctness, I am also including tests.
