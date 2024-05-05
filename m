From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: package k3s-killall script
Date: Sun, 05 May 2024 08:03:09 +0000
Message-ID: <309099.c2094674517@nixpkgs.nixlore.dev>
In-Reply-To: <309099@nixpkgs.nixlore.dev>
References: <309099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309099#issuecomment-2094674517
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This could than replace this whole section in the wiki right? https://wiki.nixos.org/wiki/K3s#Cluster_Reset

Not exactly, the killall script cleans up containers with associated data, networking components, iptables chains etc. The cluster data on server nodes (e.g. cluster datastore and token) will not be deleted.

I think the equivalent of what's described in the wiki would be [k3s-uninstall.sh](https://docs.k3s.io/installation/uninstall?_highlight=uninstall) but that's harder to package than the killall script.
