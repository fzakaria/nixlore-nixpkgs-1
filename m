From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-network: run DHCP in the background to increase its resiliency
Date: Sat, 06 Dec 2025 14:56:37 +0000
Message-ID: <307035.c3620520238@nixpkgs.nixlore.dev>
In-Reply-To: <307035@nixpkgs.nixlore.dev>
References: <307035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307035#issuecomment-3620520238
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this approach may work, the other idea is to store the pids of the started processes in a file and then kill them.
```
# Stop any running udhcpc                                                                                                                                         
for iface in ${dhcpIfShellExpr}; do                                                                                                                               
  pkill -f "udhcpc.*$iface"                                                                                                                                       
done                                                                                                                                                              
```
