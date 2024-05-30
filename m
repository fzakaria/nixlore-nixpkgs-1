From: "mogeko" <mogeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: update and release packages by official release channels
Date: Thu, 30 May 2024 05:52:55 +0000
Message-ID: <315599.c2138733560@nixpkgs.nixlore.dev>
In-Reply-To: <315599@nixpkgs.nixlore.dev>
References: <315599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315599#issuecomment-2138733560
X-GitHub-Login: mogeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about it again and found that it was **unnecessary and dangerous** to keep the "Version Number" channel.

First of all, `rke2_stable`, `rke2_latest` and `rke2_testing` can cover almost all use cases, and are more readable than `v1.30` (version number). In addition, since we will remove the "End of Life" package from Nixpkgs according to the life cycle of k8s, this means that the user's derivations may be broken.

All in all, I decided to remove the version number channel and just **keep 3 versions of everything** (I.e.: `rke2_stable`, `rke2_latest` and `rke2_testing`).
