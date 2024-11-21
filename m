From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm-manpages: fix eval on Darwin
Date: Thu, 21 Nov 2024 01:48:07 +0000
Message-ID: <357697.c2489897818@nixpkgs.nixlore.dev>
In-Reply-To: <357697@nixpkgs.nixlore.dev>
References: <357697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357697#issuecomment-2489897818
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Formatter is unhappy

Should be fixed in the push.

> we really need to get this out of the bootstrap

`llvm-manpages` is an override of `llvm`, which builds with the dependencies available to it in stage 3 — meaning no curl. It might be possible to overlay `super.llvm-manpages` for `llvm-manpages`, but I didn’t try that.
