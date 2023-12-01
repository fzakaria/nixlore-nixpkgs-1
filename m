From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix bcachefs filesystem with symlinks
Date: Fri, 01 Dec 2023 12:51:06 +0000
Message-ID: <268127.c1836069151@nixpkgs.nixlore.dev>
In-Reply-To: <268127@nixpkgs.nixlore.dev>
References: <268127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268127#issuecomment-1836069151
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd does it a completely different way, while booting it generates multiple unit files, that check the devices exist, and similar things. Since writing this patch I only have systemd stage 1 systems left, but that also still suffers from this systemd bug https://github.com/systemd/systemd/issues/8234

But as those are different, systemd does even have a shell script where a readlink like this could be placed.
