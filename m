From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-chrony-exporter: init chrony nixos module
Date: Sun, 30 Mar 2025 19:33:39 +0000
Message-ID: <394575.c2764711852@nixpkgs.nixlore.dev>
In-Reply-To: <394575@nixpkgs.nixlore.dev>
References: <394575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394575#issuecomment-2764711852
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] Have you got inspired by an existing module? (I don't have knowledge with prometheus stuff)

Prometheus itself is written in golang and provides a fully featured exporter-builder library
and api/commandline/env/configuration guidelines. Together with Grafana its a amazing
match for NixOS easy devops.

If everyone would stick to it upstream we could avoid building individual packages and services
modules at all. Just passing the repo/rev down the nixos templates. (Maybe in the future.)

Currently in reality its a wild zoo of python, perl, go and glue.

The most vanilla example I could find is the bgp frr.nix package:
- [X] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/exporters/frr.nix

With some basic hardening for the systemd and some secret sharing it could be an almost perfect master-template.
