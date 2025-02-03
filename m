From: "offby0point5" <offby0point5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: allow ACME being used with hostname "$hostname" in NginX config
Date: Mon, 03 Feb 2025 17:22:46 +0000
Message-ID: <379139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379139
X-GitHub-Login: offby0point5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What am I trying to achieve ?
My setup uses Proxmox as host system and runs NixOS in containers. I would love to have container templates that don't need to be built for each hostname to be working. So for a cluster of S3 servers I would like to just deploy 3 instances with the same template but different hostnames injected by Proxmox. In the NginX docs I read about the special `$hostname` domain, which should work.

But as soon I would want to use ACME with that 'virtualHost', when configuring NginX, there are many evaluation errors regarding the '$'. Some of them I was able to fix, but I got stuck on the ACME systemd services and timers, which I cannot rename.

I would like to see an implementation so that the ACME client would use the current host name and domain instead of one being compiled into the configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379139
