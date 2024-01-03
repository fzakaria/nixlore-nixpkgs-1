From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: EC2 Instance Status Check failure when using gp3 volumes and enabling cloud-init
Date: Wed, 03 Jan 2024 18:40:08 +0000
Message-ID: <268986.c1875803758@nixpkgs.nixlore.dev>
In-Reply-To: <268986@nixpkgs.nixlore.dev>
References: <268986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268986#issuecomment-1875803758
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by the latest commit in https://github.com/NixOS/nixpkgs/pull/273707

This is caused by cloud-init having its own dhcp client, as zimbatm suggested. `cloud-init-local.service` first makes a DHCP request, does some things, and then deletes all network configs it applied. We run into a race condition if DHCPCD starts before cloud-init-local has deleted the network configs. DHCPCD makes a request and applies the same IP configs, but cloud-init-local just deletes these configs after that, leaving your VM with no IP.

I didn't have time to dig deeper into why this happening only on gp3, but I have one theory. A gp3 volume has a default IOPS cap of 3000 irrespective of size, while a gp2 volume's iops scales with size. For an 8GB volume it would be 100 iops. Because of this, the startup time of some services might be slower than others on gp2, delaying dhcpcd long enough to start after cloud-init-local is done.
