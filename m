From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Mon, 03 Jun 2024 13:08:07 +0000
Message-ID: <286124.c2145162196@nixpkgs.nixlore.dev>
In-Reply-To: <286124@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#issuecomment-2145162196
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal

> Code looks like it just adds priority fallbacks to XDG spec. Would you have access to the XDG vars if started as a user process instead of a system process?

I don't know if user services have access to `XDG_RUNTIME_DIR` by default, but I don't think they're a great alternative. Systemd user services start and stop when the user logs in/out, unless you enable lingering, which would then apply to all user services (and I don't think the module even allows you to specify user-specific user services). I think the sandboxing options are also more limited for user services, and of course you can't integrate with system-level targets.

I want a system-level service to start a session that I can then later connect to from an interactive ssh session. For that, abduco needs to pick the same socket directory during both the service session and the ssh session.

Specifying the default `XDG_RUNTIME_DIR=/run/user/$UID` within the service (which is ugly, because it contains the current UID and can't be specified in `systemd.services.foo.environment`) doesn't help, because that directory is only created when a user actually logs in, long after the service started and bound itself to a socket. It's not the service's responsibility to create `/run/user/$UID` either, and changing the location would require also changing it for the ssh session (and other session types).

> Where did you expect it to be, $HOME wouldn’t make sense not as a user… fall back to /tmp?

My workaround is actually setting `ABDUCO_SOCKET_DIR=$HOME` manually for the service and in the ForceCommand/.profile before attaching, but that actually doesn't allow me to specify the exact path, because abduco actually uses `$ABDUCO_SOCKET_DIR/abduco/` for socket locations. Ironically, I can now choose between `$HOME/.abduco/abduco` (double abduco) or `$HOME/abduco` (not hidden), when the patch intent was to clean up my home directory.

Agreeing on the other items in the fallback order is more difficult, since it would require either changing the environment on the ssh session to unusual values, or unsetting them entirely to reach a later fallback.

Even though I can attach to my session again, I'm not convinced nixpkgs should be carrying this patch, as it might require other users with similar service/ssh splits to rediscover this patch addition upon upgrading a system to 24.05. At least, it should probably come with an edit to the `abduco(1)` manpage, which currently contains an incomplete socket directory preference list. And/or be mentioned in the release notes, perhaps.
