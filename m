From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Tue, 17 Jun 2025 12:22:48 +0000
Message-ID: <416177.c2980167256@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2980167256
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One downside of reenabing unit tests on `x86_64-linux` is that in the next version another test could crash with SIGSEGV and the list of skipped tests would need to be updated. Furthermore, it could happen that noone in review experiences a crash and then Hydra crashes with SIGSEGV (due to the randomness of the crashes).

For safety, I think the unit tests can remain disabled entirely in `x86_64-linux`, but it would be interesting to find out what's causing these segfaults and maybe fix them upstream or in the derivations and, eventually, re-enable unit tests on `x86_64-linux`.
