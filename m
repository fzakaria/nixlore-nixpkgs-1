From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Tue, 06 Aug 2024 00:37:04 +0000
Message-ID: <307068.c2270152135@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2270152135
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 80be92660 broke the autoPatchelf step in `osquery.toolchain`. Reversing the order of steps 2 and 3 in the new `for candidate in dep` loop (thus restoring the previous behavior) fixes the problem.
