From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: run systemd-run with / as the working directory
Date: Sat, 02 Nov 2024 16:48:01 +0000
Message-ID: <353079.c2453045295@nixpkgs.nixlore.dev>
In-Reply-To: <353079@nixpkgs.nixlore.dev>
References: <353079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353079#issuecomment-2453045295
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per the systemd documentation, this “defaults to the root directory when systemd is running as a system instance and the respective user's home directory if run as user”, and this unit runs on the system instance of systemd. Therefore, I don’t think we need to set this at all; we can just remove the line.

Yeah that also works. I don't mind either way.

I mainly wonder if there was any specific reason that `--same-dir` was chosen originally. I can't really think of any, I don't think we really depend on the working dir here.
