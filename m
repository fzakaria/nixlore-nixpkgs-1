From: "svobot" <svobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: Can't open files
Date: Tue, 25 Feb 2025 14:53:17 +0000
Message-ID: <379277.c2682257915@nixpkgs.nixlore.dev>
In-Reply-To: <379277@nixpkgs.nixlore.dev>
References: <379277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379277#issuecomment-2682257915
X-GitHub-Login: svobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to debug this and I'm sometimes able to temporarily fix the issue. I don't understand however what is going on.


I try running Nautilus with one of the following commands, seeing if the issue is fixed, and then quitting Nautilus again:
```
nautilus
/run/current-system/sw/bin/nautilus
/nix/store/b7iqi3m4pc3py3y71xn8dszqgzzwxxpy-nautilus-47.2/bin/nautilus
/nix/store/im5hdvgcvwz5528yd7g5f6qrzvmkf194-nautilus-46.2/bin/nautilus
```
Seemingly at random I see either of these two outputs in the terminal:
```
** Message: 15:29:08.288: Connecting to org.freedesktop.Tracker3.Miner.Files
```
or
```
** Message: 15:30:03.559: Connecting to org.freedesktop.Tracker3.Miner.Files
nautilus-application-Message: 15:30:03.559: Failed to initialize display server connection: Cannot invoke method; proxy is for the well-known name “org.gnome.Mutter.ServiceChannel” without an owner, and proxy was constructed with the G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START flag

** (org.gnome.Nautilus:39959): WARNING **: 15:30:03.725: Unable to create connection for session-wide Tracker indexer: The name org.freedesktop.Tracker3.Miner.Files was not provided by any .service files
```
If I get the additional messages visible in the second case, everything works, i.e. double clicking opens the files in the default applications, the Open with... dialog lists all the `.desktop` entries for the installed applications, and the PDF thumbnails for example are getting created.

Once "fixed", all additional invocations of `nautilus` keep working, but if I quit the first one (that produced the additional messages above) and start it again, it's broken again, until (seemingly at random) I keep starting and quitting it until it works again.
