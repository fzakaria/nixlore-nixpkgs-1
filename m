From: "pacak" <pacak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-show-asm: 0.2.25 -> 0.2.28
Date: Sat, 20 Jan 2024 14:23:20 +0000
Message-ID: <281810.c1902112831@nixpkgs.nixlore.dev>
In-Reply-To: <281810@nixpkgs.nixlore.dev>
References: <281810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281810#issuecomment-1902112831
X-GitHub-Login: pacak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure is caused by the same reason as this one:  https://github.com/pacak/cargo-show-asm/pull/231 - rustc automatically marks add as inline and doesn't include it in the output. Marking it as `#[inline(never)]` should fix the problem.
