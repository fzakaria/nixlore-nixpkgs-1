From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: run systemd-run with / as the working directory
Date: Sat, 02 Nov 2024 16:37:50 +0000
Message-ID: <353079.c2453042727@nixpkgs.nixlore.dev>
In-Reply-To: <353079@nixpkgs.nixlore.dev>
References: <353079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353079#issuecomment-2453042727
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the systemd documentation, this “defaults to the root directory when systemd is running as a system instance and the respective user's home directory if run as user”, and this unit runs on the system instance of systemd. Therefore, I don’t think we need to set this at all; we can just remove the line.
