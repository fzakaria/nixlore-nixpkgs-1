From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: package k3s-killall script
Date: Tue, 07 May 2024 04:14:32 +0000
Message-ID: <309099.c2097412311@nixpkgs.nixlore.dev>
In-Reply-To: <309099@nixpkgs.nixlore.dev>
References: <309099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309099#issuecomment-2097412311
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll throw in my own comments about trying to hook this into systemd lifecycle etc.

I think in one sense, it's very nice to make this all fully declarative and make it so disabling the k3s service cleans things up fully.

On the other hand, I think the killall script, as it's offered by upstream, is mainly suitable for manual human usage. It doesn't handle alternate interface names (if you did configure that), it removes all cni network namespaces, even if they're from a different piece of software, it deletes kubernetes iptables rules that likewise could be from another k8s tool.

Basically, it's a pretty blunt tool, and so it feels slightly scary to automatically run it.

It doesn't make it any better, but there are other NixOS modules that don't fully cleanup, like for example `virtualisation.docker.enable = false;` also leaves behind running containers, iptables rules, etc.
