From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn: cgroupsv2 by default
Date: Mon, 08 Jul 2024 22:49:00 +0000
Message-ID: <321935.c2215478979@nixpkgs.nixlore.dev>
In-Reply-To: <321935@nixpkgs.nixlore.dev>
References: <321935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321935#issuecomment-2215478979
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp 

> Can we run the activation script outside of the container before we invoke nspawn? Just like we do with systemd stage1/stage2?

Well, the issue there is that the activation script creates the `/run/current-system` symlink, but I'm guessing `/run` is going to be mounted over with tmpfs when the container starts, clearing anything activation had put there.
