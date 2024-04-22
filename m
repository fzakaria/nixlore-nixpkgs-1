From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud: `Failed to get an iterator for log entries: Logreader application only supports "file" log_type`
Date: Mon, 22 Apr 2024 17:53:10 +0000
Message-ID: <306003.c2070430200@nixpkgs.nixlore.dev>
In-Reply-To: <306003@nixpkgs.nixlore.dev>
References: <306003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306003#issuecomment-2070430200
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it is not possible to disable logreader when installing nextcloud,
> if the log_type is not set to file, or something like this?

The information which app is _enabled_ is part of the application state, not the configuration. Precisely, the information is in the `oc_appconfig` table. So we can't do much about that.

> [...] restore this behavior

There's nothing to restore though. The logreader attempted to read on NC27 already, but failed silently.
The default is still syslog. Errors can be found via `journalctl -t Nextcloud` (or `journalctl -u phpfpm-nextcloud`) by default.
