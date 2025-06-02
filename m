From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 16:09:27 +0000
Message-ID: <379731.c2931424493@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2931424493
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a way to automatically start a service that has been given in `systemd.packages`?
> 
> Add a wantedBy explicitly even if it already exists in the systemd unit file.
> 
> https://github.com/NixOS/nixpkgs/blob/910796cabe436259a29a72e8d3f5e180fc6dfacc/nixos/modules/services/wayland/hypridle.nix#L22

`wantedBy` does not enable a service automatically iirc. We might need to do something like `systemd.user.services.gcr-ssh.agent.enable = true;` (i'll test it on my machine and report back)
