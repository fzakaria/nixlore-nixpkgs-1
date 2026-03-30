From: "miguelpduarte" <miguelpduarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Mon, 30 Mar 2026 10:57:30 +0000
Message-ID: <370710.c4154100840@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-4154100840
X-GitHub-Login: miguelpduarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xieve Thanks for the hard work! I'll try and open an issue in your fork to contribute directly as well, I thought to add the information here as folks might find this (like I did) and attempt the `fstab`-based workaround posted above.

I think it's still the same issue from ARM's side that it expects that all CD/DVD drives have an entry in `/etc/fstab` as otherwise their `mount --source /dev/sr0` command doesn't work properly due to not specifying a mount point (e.g. [upstream ARM docs ref](https://github.com/automatic-ripping-machine/automatic-ripping-machine/wiki/Alternate-Install-Ubuntu#set-up-drives) + [another ref to it there](https://github.com/automatic-ripping-machine/automatic-ripping-machine/wiki/Alternate-Install-Debian#what-the-automatic-installation-script-does) and [GitHub issue reference](https://github.com/automatic-ripping-machine/automatic-ripping-machine/issues/235#issuecomment-415647659)).

The `systemd.mount` seemed to be a saner workaround than the `fstab`-based one (that since I used the wrong options for a rebuild made the system unbootable and I had to connect a display and keyboard to rollback my NixOS generation 😅) but it's not yet fully working for the unmounting side of things I think 😕 

Update: Created the issue in the fork as requested: https://github.com/xieve/automatic-ripping-machine/issues/3 let's move further discussion/debugging there 😄
