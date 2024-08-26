From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: fix rclone cmount option
Date: Mon, 26 Aug 2024 10:55:53 +0000
Message-ID: <337243.c2309926137@nixpkgs.nixlore.dev>
In-Reply-To: <337243@nixpkgs.nixlore.dev>
References: <337243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337243#issuecomment-2309926137
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, because it is definitely broken on my system.
I tracked it down to https://github.com/winfsp/cgofuse/blob/f87f5db493b56c5f4ebe482a1b7d02c7e5d572fa/fuse/host_cgo.go#L184 and strace only showed dlopen("libfuse.so.2"...)
