From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Sun, 29 Jun 2025 04:36:03 +0000
Message-ID: <419838.c3016297422@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3016297422
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ghostty also broke for me (using wayland with amd gpu), reverting to kernel 6.15.3 didn't fix it, I didn't try reverting the firmware (only found this issue afterwards). What fixed it for me, though, was making sure that ghostty used epoll instead of io_uring.

Ha.  This actually fixed the issue I was having entirely with ghostty.  Looks like https://github.com/ghostty-org/ghostty/discussions/3224 will make this configurable at some point soonish without the need to patch it.

I've ended up on 6.15.4 on sway under Wayland using the 20250627 firmware bundle.  Too early to know how this configuration will fare.
