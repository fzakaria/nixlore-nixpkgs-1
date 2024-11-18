From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild output within nixos-enter is confusing
Date: Mon, 18 Nov 2024 09:01:54 +0000
Message-ID: <356432.c2482337371@nixpkgs.nixlore.dev>
In-Reply-To: <356432@nixpkgs.nixlore.dev>
References: <356432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356432#issuecomment-2482337371
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's right. The new interface between `nixos-rebuild` and `toplevel` is the `apply` script, and it is located such that everything that inherently needs to run on the target host is executed by the `apply` script.
That includes the `systemd-run` wrapping and manipulation of the profile.

I can confirm that stc requires no change for this issue.
