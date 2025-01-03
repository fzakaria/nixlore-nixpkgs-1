From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support: cc-wrapper.sh not detecting c++ files by extension
Date: Fri, 03 Jan 2025 18:25:22 +0000
Message-ID: <357527.c2569644461@nixpkgs.nixlore.dev>
In-Reply-To: <357527@nixpkgs.nixlore.dev>
References: <357527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357527#issuecomment-2569644461
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure this patch is correct even aside from the Firefox issues; looking at `.C` and `.H` seems a bit dubious on case‐insensitive filesystems (but maybe Clang behaves the same way?), and I’m not sure this will do the right thing for mixed languages in one invocation. (Besides all the other issues of trying to heuristically parse compiler command lines in shell.)

I’d prefer to fix this issue by following the general path of doing less in the wrappers rather than more. We should let compilers handle this kind of thing when we can; they’re good at it.
