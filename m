From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Tue, 04 Jun 2024 21:05:30 +0000
Message-ID: <286124.c2148415774@nixpkgs.nixlore.dev>
In-Reply-To: <286124@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#issuecomment-2148415774
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m still not quite getting the ‘why’, just your ‘how’ @tilpner…

First: I'm not saying $HOME is the philosophically correct place for the socket to be, or that it needs to be universal. I'm open to suggestions, this is just my workaround because the patch broke attachment for me.

> Whose home directory are you attaching to if you set it to `$HOME`? Aren’t a lot of systemd services ran by users without home directories such as a user for just the service?

My service is running as a separate user with a home directory in /var/lib/ for storing its state. Yes, this does not work if you have no $HOME.

But since I'm using ssh (mosh) to attach to the abduco session, I need to have a separate user for key management anyway (not *required*, but easier). And the service has state, so if I automatically create a home directory for it, then I don't need to separately set up its permissions.

> I would have assumed it would have been best to set `$ABDUCO_SOCKET_DIR` to something in `/run` if it was a system-level service rather than using a `$HOME` from a not real user account.

I agree that the socket directory shouldn't be persistent (impermanence helps here, but obviously you can't rely on it in nixpkgs). $HOME is used as a convenient place to put it, that has already been created and had its permissions configured.
I would like to put it in a user-specific place in /run instead, if that place is set up outside the binding service.
> 
> I would like a better understanding of this since I wanted to look into switching a NixOS module to `abduco` from `tmux` to save a tiny bit on resources… especially since the server spawn into the session isn’t using any of the multiplexing features. In which case I was planning to set `$ABDUCO_SOCKET_DIR=/run/$SERVICE/$UID` rather than piling up in `/run/abduco/$MANY_UIDs`.

That works, if you create the `/run/$SERVICE` directory with the proper permissions prior to starting the service (probably with systemd-tmpfiles). The problem is, that to attach to this socket, the user will have to set their socket directory to a service-specific value instead of a user-specific value (this also rules out systemd's $RUNTIME_DIRECTORY).
In my opinion, running `abduco` should show all the sessions the current user can attach to, and not require multiple invocations with different socket directories.

Which brings us back to `/run/user/$UID/abduco/$socket`, which unfortunately does not get created at service start (and I don't want to manually create it, and potentially interfere with whatever does end up creating it).
