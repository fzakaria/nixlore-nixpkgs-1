From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS SSH decryption with boot.zfs.extraPools is worse with systemd initrd than with scripted intird
Date: Sun, 14 Jul 2024 16:14:39 +0000
Message-ID: <291223.c2227400248@nixpkgs.nixlore.dev>
In-Reply-To: <291223@nixpkgs.nixlore.dev>
References: <291223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291223#issuecomment-2227400248
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace `killall zfs` with `systemctl restart zfs-import-${poolname}.service`? This should work as the password prompt would be killed and then as the pool has been imported already, the import service will complete successfully and the system will continue to boot.
