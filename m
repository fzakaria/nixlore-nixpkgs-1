From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: 4.0 -> 4.0.2
Date: Thu, 31 Oct 2024 12:39:52 +0000
Message-ID: <352164.c2449750587@nixpkgs.nixlore.dev>
In-Reply-To: <352164@nixpkgs.nixlore.dev>
References: <352164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352164#issuecomment-2449750587
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> had to remove `bin` from the output directories to fix the build, all binaries are still in the result.

I think it would be better to keep `bin` first and add `lib` to host the dynamic libraries. That would also have broken the loop, and no package in the tree depends on `audit.out` so the dynamic libraries being moved should have no ill consequences.

Here, you are making `dev` the default output, and you put the binaries in there, none of which is usual.

Also, here is a link to the update request: https://github.com/NixOS/nixpkgs/issues/350628
