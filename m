From: "illuhad" <illuhad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Wed, 11 Dec 2024 22:46:32 +0000
Message-ID: <360893.c2537356753@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2537356753
X-GitHub-Login: illuhad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have much time this week for debugging but I've uploaded the [comgr logs & bitcode](https://github.com/user-attachments/files/18091103/artifacts.zip) in case you want to take a look.

@blenderfreaky Thanks, I don't know why we are seeing a JIT failure, but the bitcode does not actually seem to contain the kernel from your source file (only some AMD builtin kernels). So something seems definitely off, although I cannot say what exactly.

EDIT: It seems that `__ockl_image_load_2Da` is not resolved which likely causes the JIT failure. Apparently a lot of image support bitcode gets linked into the binary through the ROCm bitcode libraries, even though we're not using any of it in our example. This is what everything linked together looks like: https://godbolt.org/z/rqs78neqd
