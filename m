From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gotosocial
Date: Mon, 14 Oct 2024 03:19:15 +0000
Message-ID: <348366.c2409866953@nixpkgs.nixlore.dev>
In-Reply-To: <348366@nixpkgs.nixlore.dev>
References: <348366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348366#issuecomment-2409866953
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report @surfaceflinger. I'm able to reproduce. Hunting a little bit, I'm able to track down a related change in one of gotosocial's dependencies (go-fastcopy) to this commit: https://codeberg.org/gruf/go-fastcopy/commit/05491dc06f9527966e44eb2b9bb376031c4b24c9. The upstream dependency is referencing an `io` error value in the golang standard library here: https://github.com/golang/go/blob/b521ebb55a9b26c8824b219376c7f91f7cda6ec2/src/io/io.go#L32. 

Regardless, I am able to make the build work again by explicitly building `gotosocial` with golang 1.22. Will put up a PR here shortly. Perhaps some issue or bug was fixed in golang 1.23 that's affecting this dependency.
