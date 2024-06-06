From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Thu, 06 Jun 2024 13:23:13 +0000
Message-ID: <286124.c2152477077@nixpkgs.nixlore.dev>
In-Reply-To: <286124@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#issuecomment-2152477077
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue I see with this is that it seems you want to list sessions from another users which seems a bit weird.

That's not what I meant. I think `abduco` should (by default) list all sessions of the current user.
With the `ABDUCO_SOCKET_DIR=/run/$SERVICE/$UID` suggestion, `abduco` will only list the sessions related to `$SERVICE`, even though there might be another service that provides an attachable session to the same user. To get all possible sessions, you'd have to call `abduco` once per service with different values of `$SERVICE` in `ABDUCO_SOCKET_DIR`.

> In the past, I have written my own new bin scripts for a module that gets added to my ‘real user’ or system environment named like `service-resume` or `service-attach` or `service-admin` that just runs as a wrapper around `sudo -u serviceuser adbuco -a service-name` (which could also hold the env var, maybe be nice & echo out how to detach too).

Yes, that would work well, except for discoverability of sessions.

> Personally I find this UX a bit nicer as abduco then becomes an implementation detail rather than a command one needs to know/remember--a power user of abduco might find it more annoying but I would venture many users wouldn’t care. But even a power user might still prefer the XDG expectation are met for general, non-systemd-service use cases.

If we decide that uncluttering the home directory is worth having a non-standard socket location, then we should document that decision in the manpage (and possibly release notes).

> Even still, if XDG vars aren’t set, why would abduco _not_ be falling thru to `$HOME` anyhow if you said the XDG variables don’t exist for systemd?

That's the problem: it does, but only for the service. Let's walk through the fallback in both cases:

With the patch, the fallback order is (for some, a user-specific directory will be created inside):

- `$ABDUCO_SOCKET_DIR`
- `$XDG_RUNTIME_DIR`
- `$XDG_CACHE_HOME`
- `$HOME`
- `$TMPDIR`
- `/tmp/abduco`

After booting the server, the service starts and launches an abduco session. None of `ABDUCO_SOCKET_DIR`, `XDG_RUNTIME_DIR`, or `XDG_CACHE_HOME` are set, so it falls back to `HOME` and
creates a socket in `$HOME/.abduco`. The usual value `/run/user/$UID` would be invalid, as it doesn't exist prior to the ssh login.

When I attach from an ssh session, `ABDUCO_SOCKET_DIR` is not set, but `XDG_RUNTIME_DIR` is set to `/run/user/$UID`. abduco then creates/uses a socket directory in `/run/user/$UID`.

The problem here is not the fallback order in isolation, but that the session creation and attachment happen with different environment variables present.
