From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Tue, 22 Apr 2025 18:24:17 +0000
Message-ID: <400430.c2822136300@nixpkgs.nixlore.dev>
In-Reply-To: <400430@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#issuecomment-2822136300
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the parser on musl is still somewhat broken, it can't be correct to hard-code glibc here. Asking stdenv for the correct libc for logprof is (hopefully) a little less broken.

Replacing the parser with the musl based parser via overlay does still pass our VM test, so it is probably not *completely* broken.
