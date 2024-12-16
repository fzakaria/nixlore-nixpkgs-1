From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpraWithNvenc
Date: Mon, 16 Dec 2024 18:41:07 +0000
Message-ID: <363390.c2546371842@nixpkgs.nixlore.dev>
In-Reply-To: <363390@nixpkgs.nixlore.dev>
References: <363390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363390#issuecomment-2546371842
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some bisecting too now, the situation is more nuanced than any of us realized:
1. it was indeed broken in 2dc21c3042ff
2. neither me nor the reviewer noticed that it was unexpectedly fixed in 3c129699a435
3. since we assumed it was still broken we didn't notice that 2004f7c00f346eca5917c3f1cacaeca347fa2498 broke it again :( (edit: the fixing PR was merged between commit and approval, bad timing)

I assume the error you mentioned is `FileNotFoundError: [Errno 2] No such file or directory: './fs/bin/build_cuda_kernels.py'`?
