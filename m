From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration.pl: Fix timers resulting in old unit running
Date: Tue, 30 Apr 2024 17:25:14 +0000
Message-ID: <307562.c2086118396@nixpkgs.nixlore.dev>
In-Reply-To: <307562@nixpkgs.nixlore.dev>
References: <307562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307562#issuecomment-2086118396
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't changing `start` to a `restart` cause `ExecStop` to run twice? Once  in the old generation through the `systemctl stop` and once in the new generation through the `systemctl restart`. This seems like surprising behaviour to me and I wonder if it will break things subtly
