From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: token can't be changed after cluster init
Date: Wed, 01 May 2024 21:19:09 +0000
Message-ID: <308201.c2089156467@nixpkgs.nixlore.dev>
In-Reply-To: <308201@nixpkgs.nixlore.dev>
References: <308201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308201#issuecomment-2089156467
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Not sure how I missed those instructions.

However, I think code changes are still needed. I've been trying to follow the instructions, but I'm finding quite a few things still get left behind on the system. In particular, processes and systemd units. I've been trying to adapt parts of this script to get rid of these: https://github.com/dbruno74/k3s-dbruno/blob/main/k3s-killall.sh

I notice the Ansible instructions linked from the wiki contain some extra steps, such as clearing journalctl logs and rebooting. Maybe the rebooting will help get rid of old systemd units, but I'd rather not reboot as it's not very Nix-y.

I think you're right that data files of persistent services should stay. However, I think that setting `k3s.enable = false` should ensure that all *processes* are killed.

Less urgent, but it would also be nice to minimize the amount of data files scattered all over the system, as there are currently an alarming number of stateful paths (`/var/lib/rancher`, `/etc/rancher`, `/var/lib/kubelet`, `/run/k3s`, `/run/netns`, etc.).

In an ideal world, I think you would destroy a cluster like this: 1) set `k3s.enable = false` and rebuild, 2) delete a single data directory[^1].
 
[^1]: By comparison, look at another stateful service, `services.postgresql`. It offers an option you can set like `services.postgresql.dataDir = "/data/postgresql";`. To remove it, all you have to do is disable the service and then delete this data dir. I appreciate that K3S is more complicated than Postgres. But it does offer enough configurability that I think we could work towards this ideal: https://docs.k3s.io/cli/server#data
