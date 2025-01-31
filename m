From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable LIBCLANG_BUILD_STATIC
Date: Fri, 31 Jan 2025 09:50:42 +0000
Message-ID: <316578.c2626790667@nixpkgs.nixlore.dev>
In-Reply-To: <316578@nixpkgs.nixlore.dev>
References: <316578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316578#issuecomment-2626790667
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unclear if we want nixpkgs to provide this in the base clang build, since it will bloat it. Perhaps it would be useful as its own derivation or output? Similar to glibc.static.

Edit:
* I see that I slightly misunderstood; it's about the combined .a file.
* Similar discussion in:
  * https://github.com/NixOS/nixpkgs/issues/230616
  * https://github.com/NixOS/nixpkgs/issues/164141

Idea: what if we had a downstream derivivation which combined the existing .a files. Main risk is if there is something special about how libclang.a is built other than putting all the symbols together.
