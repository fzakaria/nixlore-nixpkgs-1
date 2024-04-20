From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] protonvpn-gui: 4.1.10 -> 4.3.0
Date: Sat, 20 Apr 2024 10:39:52 +0000
Message-ID: <302011.c2067634144@nixpkgs.nixlore.dev>
In-Reply-To: <302011@nixpkgs.nixlore.dev>
References: <302011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302011#issuecomment-2067634144
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have updated the PR to the newest version. But now I cannot get a connection:
> 
> ```
> 2024-04-19T17:42:13.840848 | proton.vpn.app.gtk.widgets.main.exception_handler:164 | ERROR | APP:ERROR | Reconnection not possible due to authentication error.
> Traceback (most recent call last):
>   File "/nix/store/jii93xw34lkdvqgwpzj1yrhz9mxqxrp6-protonvpn-gui-4.3.0/lib/python3.11/site-packages/proton/vpn/app/gtk/services/reconnector/reconnector.py", line 148, in _on_reconnection_error
>     raise AuthenticationError("Reconnection not possible due to authentication error.")
> proton.vpn.connection.exceptions.AuthenticationError: Reconnection not possible due to authentication error.
> ```
> 
> I would assume this might be related to my account, but wanted to see if you are having the same issue. This also happens to me with your branch @Andreas02-dev .

Just to be on the safe side, I've removed `~/.cache/Proton` and `~/.config/Proton` and removed all Proton entries from Gnome Keyring before testing the PR again, and everything works correctly for me, so it seems your account is having an issue.

At least we know that this build works now, so we should be able to merge this, right?
