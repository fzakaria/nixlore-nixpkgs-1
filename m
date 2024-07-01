From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix SSH in initrd
Date: Mon, 01 Jul 2024 13:03:04 +0000
Message-ID: <323796.c2200087782@nixpkgs.nixlore.dev>
In-Reply-To: <323796@nixpkgs.nixlore.dev>
References: <323796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323796#issuecomment-2200087782
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can’t you just copy_bin_and_libs the sshd-session thing too in boot.initrd.extraUtilsCommands?

No. The `sshd` binary has `${openssh}/libexec/sshd-session` as a hard coded constant. We'd have to patch that constant somehow to point to `extraUtils`, which is nontrivial.
