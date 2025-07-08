From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix run0 failing to run commands
Date: Tue, 08 Jul 2025 14:35:10 +0000
Message-ID: <419588.c3049217886@nixpkgs.nixlore.dev>
In-Reply-To: <419588@nixpkgs.nixlore.dev>
References: <419588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419588#issuecomment-3049217886
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, yea, it must be noted that `run0` is simply `systemd-run` with different CLI syntax. "Disabling" `run0` doesn't make any sense because all you did was remove a CLI, not the tool that can actually do the things it does. I think the ability to opt out of `run0` is giving a false sense of having disabled some privilege escalation mechanism, when nothing has been disabled. Even `systemd-run` isn't the thing doing the privilege escalation; that's polkit. 100% of the security of `run0` is defined by your polkit policies. I really think anything more complicated than `mkIf config.security.polkit.enable ` is pointless.
