From: "adamnejm" <adamnejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Sat, 19 Oct 2024 23:18:25 +0000
Message-ID: <342082.c2424281283@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2424281283
X-GitHub-Login: adamnejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like those warnings were suppressed in NixOS for the last [10 years](https://github.com/NixOS/nixpkgs/commit/8f42f33c456127183703c778d9d31bc46483ebf9) and indeed are only now showing due to LVM breaking `LVM_SUPPRESS_FD_WARNINGS`.  
  
Furthermore, the leakage only happens with the rather clunky script-based Stage 1 initrd. Switching over to systemd with `boot.initrd.systemd.enable = true` seems to resolve this issue. Yay?
