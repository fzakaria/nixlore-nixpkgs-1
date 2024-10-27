From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable systemd-machine-id-commit.service
Date: Sun, 27 Oct 2024 02:35:45 +0000
Message-ID: <351151.c2439811304@nixpkgs.nixlore.dev>
In-Reply-To: <351151@nixpkgs.nixlore.dev>
References: <351151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351151#issuecomment-2439811304
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not work well with https://github.com/nix-community/impermanence (or more precisely, the other way around), since when `/etc/machine-id` is persisted by impermanence, it's created as a bind mount, unintentionally triggering `systemd-machine-id-commit.service`. Some workaround should be implemented on impermanence side.
