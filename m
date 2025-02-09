From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ntfy-sh: Does not work after enabling
Date: Sun, 09 Feb 2025 12:49:46 +0000
Message-ID: <380598.c2646250190@nixpkgs.nixlore.dev>
In-Reply-To: <380598@nixpkgs.nixlore.dev>
References: <380598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380598#issuecomment-2646250190
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the service - after debugging for hours, even with `strace` because this service does not tell you anything about what pathes it cannot access, just "IO Error" or something like that - running now, I don't exactly know how?

But I cannot `ntfy user list` (as normal user or as `ntfy-sh` user) that tells me:

```
auth-file does not exist; please start the server at least once to create it
```

Even though

```
$ systemctl is-active ntfy-sh.service
active
```

and I also see log output with `journalctl`.

---

Ninja-edit: As `root` it works: `sudo ntfy user list` - is this _really_ how it is intended to be? @happysalada @Tom-Hubrecht
