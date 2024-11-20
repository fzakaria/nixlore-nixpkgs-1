From: "Luminger" <Luminger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd service fails to start on unstable
Date: Wed, 20 Nov 2024 13:05:17 +0000
Message-ID: <344901.c2488534611@nixpkgs.nixlore.dev>
In-Reply-To: <344901@nixpkgs.nixlore.dev>
References: <344901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344901#issuecomment-2488534611
X-GitHub-Login: Luminger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an interesting dive into systemd.

You're right, arguing upstream about replacing `L` with `L+` would be one way of doing so, but this has potential to mess with a lot of peoples systems in unexpected ways. I'd think that they'd have it set to `L+` in the first place if it would have been a clear cut solution.

I'm more in favor of teaching `systemd-tmpfiles` proper logging and submitting a patch upstream. `systemd-tmpfiles` does not emit any logs at all unless `SYSTEMD_LOG_LEVEL` is set to 7 (debug).

They already generate a somewhat good error message:
```
[...]
Running create action for entry L /var/run
"/var/run" is not a symlink or does not point to the correct path.
[...]
```

Interestingly enough, the [man page of `systemd-tmpfiles`](https://www.freedesktop.org/software/systemd/man/latest/systemd-tmpfiles-setup.service.html#Exit%20status) states the following:

> Note: when creating items, if the target already exists, but is of the wrong type or otherwise does not match the requested state, and forced operation has not been requested with "+", a message is emitted, but the failure is otherwise ignored.

Which would make this behavior a bug or regression.

Edit: Indeed, it's a matter of [patching a single line](https://github.com/systemd/systemd/blob/52b0351a154e9ad3f6a62c5de61198e454d86ecb/src/tmpfiles/tmpfiles.c#L2466). I'll contribute this back to systemd and filter for other messages that got potentially swallowed like this as well.
