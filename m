From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd functions changed or broken running networkd and NixOS 23.11
Date: Mon, 11 Dec 2023 14:52:34 +0000
Message-ID: <272426.c1850236620@nixpkgs.nixlore.dev>
In-Reply-To: <272426@nixpkgs.nixlore.dev>
References: <272426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272426#issuecomment-1850236620
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm pretty convinced this issue is a systemd bug and not an nsncd bug due to the above comment. Are you ok with renaming it?

My guess it's a regression introduced in : https://github.com/systemd/systemd/pull/28370

The commit changes so that `127.0.0.1` always resolves to `localhost` instead of the list of aliases in `/etc/hosts` which sounds it could be related to the problem here.

Wanna try a revert of that commit and see if it fixes your issue? we can then discuss upstream what is up with this
