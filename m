From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security/wrappers: pam may fail if one of the security wrappers has incorrect capabilities set
Date: Tue, 15 Apr 2025 18:20:53 +0000
Message-ID: <398934.c2807096522@nixpkgs.nixlore.dev>
In-Reply-To: <398934@nixpkgs.nixlore.dev>
References: <398934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398934#issuecomment-2807096522
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this specific bug happened because of `gamemoded`'s wrapper.
As it happen, I had made a wrapper for `gamemoded` long ago, which added `cap_sys_nice+pie`.
Later, I activated `enabledRenice`, which enabled another wrapper. The problem is the following: capabilities were merged, causing this duplicate entry.
This should not happen, or duplicates should at least be eliminated.
