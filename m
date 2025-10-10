From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 10 Oct 2025 13:16:29 +0000
Message-ID: <380731.c3390044374@nixpkgs.nixlore.dev>
In-Reply-To: <380731@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#issuecomment-3390044374
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 I can't comment on the last review (not sure why?), so I will do it here:
This has been mentioned before, and I proposed to use `tempfs` instead of `yes` for the `ProtectHome` attribute. A possibility is also to make it `read-only`, but I am not sure how much it would differ from not enabling the option at all. The process could still read everything in the home directories, which is not needed by the service, it just needs access to it so it can read how much is of the drive is used.

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectHome=
