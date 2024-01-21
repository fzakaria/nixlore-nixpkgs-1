From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless Podman container cannot resolve DNS after enabling systemd-resolved
Date: Sun, 21 Jan 2024 16:54:05 +0000
Message-ID: <282361.c1902694249@nixpkgs.nixlore.dev>
In-Reply-To: <282361@nixpkgs.nixlore.dev>
References: <282361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282361#issuecomment-1902694249
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benaryorg, please use [my NixOS config + installer script](https://github.com/thefossguy/prathams-nixos/) to create a VM of your own and test it (if you are willing to do so). Please follow these steps to install NixOS with my config in a VM:
1. Create the VM's disk with a minimum size of 64 GB.
2. From the live ISO, do a `git clone https://github.com/thefossguy/prathams-nixos && cd prathams-nixos && git checkout de8bae6faab3e4cba523f8eb41656bcb12f9fc8a`.
3. Apply [this patch](https://gist.githubusercontent.com/thefossguy/d8a954c6233e5a579181bf87ae2a41a8/raw/544eadfb217e85f198418d35aa567e2b01823a00/prathams-nixos.patch) to my NixOS config repo, so things like unnecessary containers for testing aren't created (Gitea depends on Caddy and Caddy will fail it it can't find **valid** certificates! This patch removes those containers.) and the `pratham` user has the password `asdf`.
4. Start the installer script with this command: `sudo ./install.sh <drive> reddish virt 2>&1 | tee install.log`. ("syntax" for the installer script is in the README. **Please make sure that you use the hostname `reddish` or the podman services will not be enabled.**)
5. Once the installer finishes, reboot and login as `pratham` with the password `asdf`. (Enjoy sudo without password, disabled with the aforementioned patch.)
6. The Gitea server will start after `podman-init.service` exits cleanly. If `podman-init.service` hasn't automatically started on the **first boot**, just reboot. This is a minor issue with user services managed by home-manager.

(**Warning:** This is a very opinionated NixOS config so there will be some weird things like the first launch of Neovim will install the plugins and the sort. Sorry about that.)

With the checked-out commit, systemd-resolved is disabled. So, with the first generation, DNS resolution **will work** form the container(s). After adding the line `services.resolved.enable = true;` to the `configuration.nix` file and rebooting into the new generation, DNS resolution fails. I tested the patches from my end and hopefully they replicate on your side too. :)

**EDIT:** Please go through the edits on my previous comment. :)
