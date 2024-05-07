From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: package k3s-killall script
Date: Tue, 07 May 2024 09:48:58 +0000
Message-ID: <309099.c2097898267@nixpkgs.nixlore.dev>
In-Reply-To: <309099@nixpkgs.nixlore.dev>
References: <309099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309099#issuecomment-2097898267
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews!

I'm also not super happy with the `sed`ing but copying the script would make it very possible to miss upstream changes. The script hasn't been changed upstream that often recently, but once in a while there are smaller adjustments. I also thought about patching the script, but I'm afraid that this may requires several diffs for different versions.

I tried to make the `sed` stuff less fragile by checking whether the expected patterns are really found and erroring if not. Still not stable but I hope that major bugs will be detected together with the tests.
