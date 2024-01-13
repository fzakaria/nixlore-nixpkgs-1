From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Sat, 13 Jan 2024 21:37:01 +0000
Message-ID: <275195.c1890774802@nixpkgs.nixlore.dev>
In-Reply-To: <275195@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#issuecomment-1890774802
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python311Packages.ale-py` fails to build because of [the recent changes shipped in GCC13](https://gcc.gnu.org/gcc-13/porting_to.html).
I have opened an [issue upstream](https://github.com/Farama-Foundation/Arcade-Learning-Environment/issues/502).
In the meantime, I feel like enforcing the use of GCC12 might be easier for us than patching all the individual files with `include <cstdint>` additions.
