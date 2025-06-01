From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sun, 01 Jun 2025 20:38:19 +0000
Message-ID: <379731.c2927860848@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2927860848
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I have been silly and assumed `startAgent` used `gnome-keyring` under the hood. That is not the case, as it uses openssh's native agent and is not related to `gnome-keyring` in any way.

~What this means is, the process of deprecating `gnome-keyring`'s ssh agent will be trivial and simply involve defaulting `gcr-ssh-agent.enable` to `gnome-keyring.enable`. This will essentially guarantee a smooth transition for people who aren't aware of the upstream changes.~

I do want to apologize for my misleading comments on the matter, as I mixed up the two options.

I will update the documentation accordingly, and ensure the sane default is set.

Now my question is, what happens if one were to enable both `gcr-ssh-agent.enable` and `ssh.startAgent` at the same time? This will surely lead to conflicts and I'd like your inputs as to how we would handle this. Perhaps throw a warning?

EDIT: Forget the part I added on defaulting to a config value, I forgot this was not possible.
