From: "emsknock" <emsknock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Sat, 29 Nov 2025 18:59:41 +0000
Message-ID: <357437.c3591870507@nixpkgs.nixlore.dev>
In-Reply-To: <357437@nixpkgs.nixlore.dev>
References: <357437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357437#issuecomment-3591870507
X-GitHub-Login: emsknock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason `proxy-set = lib.stringLength cfg.userProxyPath > 0` apparently evaluated to `true` for me when trying this out even though I don't have `services.gnome.gnome-keyring.enable` set. This lead to the user service crashing with `dial unix /run/user/1000/keyring/ssh: connect: no such file or directory`. Manually overriding `proxy-set = false` naturally fixed the issue. Not sure how this happened – I can't spot anything wrong with the code.
