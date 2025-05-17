From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 17 May 2025 14:53:13 +0000
Message-ID: <388463.c2888439311@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2888439311
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could auto-set [sieve_script_bin_path](https://doc.dovecot.org/main/core/plugins/sieve.html#sieve_script_bin_path) in relevant keys (where section.type == "sieve_script"?) to the service's [RuntimeDirectory](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=) which gets removed when the service is stopped, and let dovecot compile all scripts itself. I haven't thought about it too hard but I think that should solve all the issues and allow using settings for this.
