From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Fri, 14 Nov 2025 16:41:57 +0000
Message-ID: <413932.c3533640099@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-3533640099
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Coming back to report that it looks like my original problem is now fixed on 6.12.57 after a recent nixpkgs update. I have hibernated and suspended a dozen times since yesterday and didn't manage to get it to freeze.
> 
> Are you hibernating with wifi and bluetooth turned off? Because I am running the same kernel and have turn off WiFi and BT. Otherwise hibernate gets stuck and crashes into tty and I can't run any commands (says Input/output error).
> 
> Moreover - I tried that systemd service as well to turn off WiFi and BT but it won't work at all. I have even tried /etc/systemd/system-sleep scripts but that didn't work. Also tried using rfkill in systemd services. Nothing is working. Can someone give me some ideas?

I don't disable wifi or bluetooth before hibernate and never have. The last kernel on which this worked correctly and without freezes has been until recently 6.6.91. It started working again in 6.12.57, although I didn't bisect it this time, so some earlier versions might work as well.
