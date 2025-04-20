From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-resolved: add RFC6762 (MuilticastDNS) support
Date: Sun, 20 Apr 2025 01:29:45 +0000
Message-ID: <399101.r2780123786@nixpkgs.nixlore.dev>
In-Reply-To: <399101@nixpkgs.nixlore.dev>
References: <399101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399101#pullrequestreview-2780123786
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO hand picking options like this that we bless with dedicated nixos options when `extraConfig` is right there is confusing and misleading. I do not think it's good that we have done that for other `resolved.conf` settings already, and I think it's especially bad that we've done that to an absurd degree with our `networkd` configs. I would much rather see the `resolved.conf` settings done in [an RFC 42 style freeform option](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) like we usually do nowadays. Especially since that doesn't require us to duplicate systemd documentation and doesn't require us to be exhaustive about the option type even though acceptable values may change in the future.
