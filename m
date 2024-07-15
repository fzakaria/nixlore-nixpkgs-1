From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.joblib: update and fix lscpu warning
Date: Mon, 15 Jul 2024 22:17:31 +0000
Message-ID: <322374.c2229531536@nixpkgs.nixlore.dev>
In-Reply-To: <322374@nixpkgs.nixlore.dev>
References: <322374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322374#issuecomment-2229531536
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug a little bit deeper. `lscpu` won't work because it uses `/sys/devices/system/cpu/possible`, which is not present in sandbox environment. After looking at different environment variables, I have found 2 solutions to the problem:
1. Use `NIX_BUILD_TOP == "/build"`, since it's unlikely that you would have a `/build` directory unless in chroot.
2. Check for `/sys`, which is required by `lscpu`. Though not sure how that would play out on darwin, and other OS. But that might be a better option after all.
