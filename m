From: "emsknock" <emsknock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Wed, 03 Dec 2025 17:33:27 +0000
Message-ID: <357437.c3608000837@nixpkgs.nixlore.dev>
In-Reply-To: <357437@nixpkgs.nixlore.dev>
References: <357437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357437#issuecomment-3608000837
X-GitHub-Login: emsknock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah my first instinct was a precedence issue too but I checked it in the REPL and that wasn't it. I double-checked that I indeed do not have `services.gnome.gnome-keyring.enable` set – in fact I didn't have anything mathing the string "gnome" set – but _nevertheless_ manually setting `services.gnome.gnome-keyring.enable = false` and `services.gnome.gcr-ssh-agent.enable = false` seemed to fix the issue… Not sure what's that about, I'm guessing having tried Gnome a while back has left those two somehow haunting my system? In any case, seems like the issue was with me and not this PR!
