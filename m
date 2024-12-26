From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: don't require network-online.target for multi-user.taget v2
Date: Thu, 26 Dec 2024 14:43:39 +0000
Message-ID: <365809.c2562845356@nixpkgs.nixlore.dev>
In-Reply-To: <365809@nixpkgs.nixlore.dev>
References: <365809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365809#issuecomment-2562845356
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, `nixosTests.networking.networkmanager` was passing. Maybe the test script was doing something that would start the service.

Anyway, I don't know how NetworkManager is supposed to be started: for comparison dhcpcd wants network.target and is wanted by multi-user.target, while network-manager for some reason is wanted by network.target, but there's a NetworkManager-ensure-profiles service part of multi-user that pulls NetworkManager.service in...
