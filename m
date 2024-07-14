From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: put mount helpers in /sbin
Date: Sun, 14 Jul 2024 01:58:18 +0000
Message-ID: <326855.c2227165778@nixpkgs.nixlore.dev>
In-Reply-To: <326855@nixpkgs.nixlore.dev>
References: <326855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326855#issuecomment-2227165778
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably instead just make `/sbin` a symlink to `/bin` in stage 1 tbh. That's how I fixed it in my local test. We could just remove `/sbin` from the `pathsToLink` and then set `"/sbin".source = "${initrdBinEnv}/bin";` instead of `sbin`
