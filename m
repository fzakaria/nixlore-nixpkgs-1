From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/etcd: fixes etcd failing to start at boot and add openFirewall option
Date: Sun, 07 Jan 2024 01:10:38 +0000
Message-ID: <279268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279268
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes etcd failing to start at boot for network and firewall not being ready and etcd peers being unavailable because of network/firewall
    
* configure etcd systemd unit to:
    
  - delay etcd start-up until network and firewall are ready
  - restart on failure and be always on
    
* add openFirewall option

* nixos/etcd: fix etcd category from misc to databases

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279268
base-commit: 1aa4e31045559f9edf650503363fd5390e1066be
