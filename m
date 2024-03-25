From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Include upstream patch detecting virtualbox on proprietary system
Date: Mon, 25 Mar 2024 20:44:22 +0000
Message-ID: <298901.r1958743112@nixpkgs.nixlore.dev>
In-Reply-To: <298901@nixpkgs.nixlore.dev>
References: <298901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298901#pullrequestreview-1958743112
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Personally, I'm not a fan of this change. We tend to only include very nixos-specific patches for systemd that cannot realistically be upstreamed. It is acceptable to add patches that *have* been merged upstream, but I tend to think this is only really for fairly urgent bug fixes. It is *far more preferable* to get the patch backported to the next minor systemd release and just wait for that on NixOS.

In the meantime, users who want the patch anyway can patch systemd themselves without rebuilding the world with the `systemd.package` nixos option.
