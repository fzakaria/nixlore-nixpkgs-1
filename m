From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mountns: init at 0.1.1
Date: Tue, 03 Jun 2025 18:17:53 +0000
Message-ID: <412779.c2936601894@nixpkgs.nixlore.dev>
In-Reply-To: <412779@nixpkgs.nixlore.dev>
References: <412779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412779#issuecomment-2936601894
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an initial upstreaming of the software so looking at the source repo is might be misleading. This is currently deployed via an internal tree. As everything runs on NixOS this is quite feasible since I can just in-line the code with the config without having to put a whole CI/CD pipeline behind it. I'm doing this b/c I received a few requests to make available the same functionality I'm already offering as a service on my machines and in my org.

If the concern is around maintenance, I think this is pretty safe. The actual core logic is just two syscalls (via their glibc wrappers) so I'm counting on Linus that they won't change, probably ever. The public API of libpam (the interface it's implementing), hasn't change in at least 15y so this part doesn't seem that risky either.
