From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanta-agent: init at 2.9.0
Date: Wed, 28 Aug 2024 19:02:29 +0000
Message-ID: <335132.c2316058970@nixpkgs.nixlore.dev>
In-Reply-To: <335132@nixpkgs.nixlore.dev>
References: <335132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335132#issuecomment-2316058970
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@motiejus I've started working on the systemd service https://codeberg.org/mateidibu/nix-config/src/commit/8fb7620806e15e68332af0d51ede1da7e388e6cd/hosts/x570/vanta/vanta-agent-service.nix, but I'm having some issues: 
its `metalauncher` expects to find the other executables in `/var/vanta/`

if I symlink the entire directory to the nix store, it then complains about not being able to write logs in `/var/vanta/log/`

if I create a read+write `/var/vanta/` with tmpfiles.d, and symlink the binaries into there, it complains that `/var/vanta/launcher` is "writable by non-root", presumably because it seems the symlink's permissions as `lrwxrwxrwx`, even though the file it's pointing to is `-r-xr-xr-x`

this is the error from `metalauncher`'s logs:
```json
{
  "caller": "telemetry.go:117",
  "error": "file is writable by non-root",
  "msg": "could not start the launcher cmd",
  "proc": "metalauncher",
  "ts": "2024-08-28T13:53:02.028213481Z"
}
```

it's not possible to patch the paths in the binaries themselves, right? it'd completely mess up the offsets

maybe making `/var/vanta` be composed of a tmpfs read-write overlay over the read-only nix store ?
