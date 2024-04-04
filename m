From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Thu, 04 Apr 2024 11:51:56 +0000
Message-ID: <299589.c2036960321@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2036960321
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An option would be to cherry-pick [llvm/llvm-project@7e28234](https://github.com/llvm/llvm-project/commit/7e2823438e920d25364ff92b62ad90020c31bb59) to ROCm's LLVM.

I have backported this commit here https://github.com/mschwaig/llvm-project/commit/527b6eaf13b5bdcf3d825d150badb091b330e9f4 and it looks like that will work. The size of `composable_kernel` and `miopen` goes down from 3.7 GB to 1.3 GB when I do this.

What I'm still having trouble with:
1. ~Applying this commit as a patch in Nix. For some reason none of the changes, besides the ones creating new files, apply at all because the files in question are not found. I suspect that this has something to do with `sourceRoot`, but I could not figure out how to get past that issue.~
2. Right now I'm just wrapping `clang-offload-bundler` to add the `-compress` argument instead of only modifying the relevant invocations, which I was not able to identify yet. This might be fine, but I am not sure.
3. ~I have not tested that applications keep working.~

You can find what I have here: https://github.com/mschwaig/nixpkgs/commit/fe795d453cc298ea436bd27d6896fdd9d2ec8aa6

To conserve reviewer's time I am moving this back into the draft stage.
