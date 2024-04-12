From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Fri, 12 Apr 2024 20:20:21 +0000
Message-ID: <302300.c2052470827@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-2052470827
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, with `-19 --long` for kernel modules (messed around in the relevant makefile fromt he kernel sourcetree) I got 10% increase of `linuxKernel.kernels.linux_6_1`.
Then I compressed the `.ko` files manually with a dictionary trained on these files before. Then I got it down to a 4% increase (though I'll need to dig a bit into it why it's not even less). That being said, I'll need to understand how the kernel does zstd decompression actually and how we can inject a dictionary into it.
