From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system: fix the systemd-network-wait-online@ template.
Date: Wed, 01 May 2024 17:47:17 +0000
Message-ID: <308323.c2088832946@nixpkgs.nixlore.dev>
In-Reply-To: <308323@nixpkgs.nixlore.dev>
References: <308323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308323#issuecomment-2088832946
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. [Upstream](https://github.com/systemd/systemd/blob/main/units/systemd-networkd-wait-online%40.service.in) uses `%i` to template the interface name as well.

Comparing to upstream we still have a few differences that I'm not sure are correct:
We have `Requisite` instead of `BindsTo` so if `systemd-networkd` is stopped or skipped, we still still start `systemd-network-wait-online@`?
We are also missing `DefaultDependencies=no`. Not sure what net effect that will have.
