From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud broken
Date: Mon, 08 Jul 2024 19:36:59 +0000
Message-ID: <325629.c2215021980@nixpkgs.nixlore.dev>
In-Reply-To: <325629@nixpkgs.nixlore.dev>
References: <325629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325629#issuecomment-2215021980
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's a known issue: https://github.com/NixOS/nixpkgs/issues/226339.

Unfortunately, the underlying bug is not related to pcloud itself, but to patchelf (an application used internally by Nix) whose maintainers don't have enough time to review my patches at the moment.

Fortunately, you can just apply the appropriate patch locally:

https://discourse.nixos.org/t/pcloud-gives-segmentation-fault/31330/5?u=patryk27    
(https://gist.github.com/zarelit/c71518fe1272703788d3b5f570ef12e9)

Since the problem is already tracked in https://github.com/NixOS/nixpkgs/issues/226339, I'll close this issue.
