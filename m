From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: nixos /var/lib/AccountsService/users/$username file is patched by services.displayManager.preStart
Date: Tue, 30 Apr 2024 13:58:19 +0000
Message-ID: <307993.c2085412821@nixpkgs.nixlore.dev>
In-Reply-To: <307993@nixpkgs.nixlore.dev>
References: <307993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307993#issuecomment-2085412821
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is working as expected. The purpose of `services.displayManager.defaultSession` is to set all users’ default session to the one specified. (And there is really no other way to do that.)

To allow setting different sessions for each user, the following options exist:

- Add support for declarative and immutable AccountsService per-user configs. But since AccountsService is designed with being able to edit those files in mind and the API [discards errors](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/issues/7), it is probably not a good idea to promote that.

- Change `set-session.py` to support different sessions for different users.
