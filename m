From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cockpit-machines
Date: Sat, 10 Feb 2024 03:56:11 +0000
Message-ID: <287644.c1936846440@nixpkgs.nixlore.dev>
In-Reply-To: <287644@nixpkgs.nixlore.dev>
References: <287644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287644#issuecomment-1936846440
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some information I found:

[This article](https://fictionbecomesfact.com/nixos-cockpit-machines) mentions that in the NUR has packaged cockpit-machines like this one:
https://github.com/nix-community/nur-combined/blob/4adeb491423345da5c831d339cd7c6dcfc7bc697/repos/procyon/nix/pkgs/cockpit-machines/default.nix

But when installed, as mentioned in the ticket for cockpit one cannot create a VM because it shows "No results found" on the OS select input:
![image](https://github.com/NixOS/nixpkgs/assets/17091659/d5b75a56-848b-40ea-a631-56d982e2975a)

This is because we lack two deps: libosinfo and osinfo-db as mentioned by [this comment](https://github.com/NixOS/nixpkgs/issues/38161#issuecomment-1330553392) but just installing those in `systemPackages` don't work.
