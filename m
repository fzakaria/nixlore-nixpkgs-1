From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex closure size on aarch64-darwin
Date: Sun, 14 Jul 2024 09:58:47 +0000
Message-ID: <314271.c2227287206@nixpkgs.nixlore.dev>
In-Reply-To: <314271@nixpkgs.nixlore.dev>
References: <314271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314271#issuecomment-2227287206
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you take a closer look at the closure using `nix-tree`?

Most of the packages listed here are very small each but I see GHC in the list which has a huge closure and shouldn't be a runtime dep. IIRC it wasn't quite 5GiB but certainly a few GiB.

GHC has crept into the runtime closure a few times already in the past due to leftover references.

cc @NixOS/haskell
