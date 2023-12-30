From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: fix ipv6 detection compile error in configure script
Date: Sat, 30 Dec 2023 18:37:47 +0000
Message-ID: <277471.c1872581028@nixpkgs.nixlore.dev>
In-Reply-To: <277471@nixpkgs.nixlore.dev>
References: <277471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277471#issuecomment-1872581028
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/curl/curl/commit/ae75db3527461248b0a7b1686df52200d28d83b9.patch
> 
> Would pulling this patch be sufficient? I see the checked in patch only changes `configure.ac`, rather than both `configure` and `configure.ac`.

there is not a `configure` script upstream, https://github.com/curl/curl. so the author must generate it from `configure.ac` before they package the source release.

additionally, after looking around the pkg to answer your question, i noticed that the curl package can not use `fetchpatch` https://github.com/NixOS/nixpkgs/blob/84563fcd998e115ad3e4d0d84920ecc444caf9c4/pkgs/tools/networking/curl/default.nix#L41-L44
