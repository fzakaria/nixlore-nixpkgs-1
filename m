From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 18:42:50 +0000
Message-ID: <379731.rc2121912051@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121809334@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121809334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121912051
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix

> I found:
> 
> https://gitlab.gnome.org/GNOME/gcr/-/blob/main/gcr/gcr-ssh-agent.socket.in https://gitlab.gnome.org/GNOME/gcr/-/blob/main/gcr/gcr-ssh-agent.service.in
> 
> but for some reason they are not in the output path.

They are, it's just in a different output. The default for `gcr_4` seems to be `bin`, as you can see when just using `nix build path/to/nixpkgs#gcr_4` (it creates a `result-bin` directory). If you use `gcr_4.out` though, you actually get the service
