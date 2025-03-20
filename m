From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dnsmasq: Fix failure on read-only /etc when resolveLocalQueries=false
Date: Thu, 20 Mar 2025 17:04:37 +0000
Message-ID: <391610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391610
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue where dnsmasq fails to start if /etc is read-only and services.dnsmasq.resolveLocalQueries = false. 

Previously, the preStart script unconditionally ran: touch /etc/dnsmasq-{conf,resolv}.conf, these files are only needed when resolveLocalQueries = true. Now, the script only touches them when necessary.

Closes #388054 
Maintainers: @fpletz @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391610
base-commit: 98badb5358b743bee2b418506b98d77439cdbc57
