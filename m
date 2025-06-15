From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-backgroundremoval fails to build with CUDA enabled
Date: Sun, 15 Jun 2025 23:49:13 +0000
Message-ID: <335605.c2974766669@nixpkgs.nixlore.dev>
In-Reply-To: <335605@nixpkgs.nixlore.dev>
References: <335605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335605#issuecomment-2974766669
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like https://github.com/NixOS/nixpkgs/pull/414647 fixes this.
Alternatively setting the additional `cmakeFlags = [ "-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cudatoolkit}" ];` (via `overrideAttrs`) also avoids this issue.
