From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dnsmasq: Fix failure on read-only /etc when resolveLocalQueries=false
Date: Fri, 21 Mar 2025 06:03:30 +0000
Message-ID: <391738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391738
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue where dnsmasq fails to start if /etc is read-only and services.dnsmasq.resolveLocalQueries = false.

Previously, the preStart script unconditionally ran: touch /etc/dnsmasq-{conf,resolv}.conf, these files are only needed when resolveLocalQueries = true. Now, the script only touches them when necessary.

Closes https://github.com/NixOS/nixpkgs/issues/388054
Maintainers: @fpletz @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391738
base-commit: 963f97c0792f299d42f6ff9245618383bbce825e
