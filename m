From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless Podman container cannot resolve DNS after enabling systemd-resolved
Date: Sat, 20 Jan 2024 16:42:35 +0000
Message-ID: <282361.c1902171440@nixpkgs.nixlore.dev>
In-Reply-To: <282361@nixpkgs.nixlore.dev>
References: <282361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282361#issuecomment-1902171440
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not an issue. Do you have any idea how to "debug" this? I assumed adding aardvark-dns to the PATH might prevent it but as I mentioned, it doesn't work. Comparing two NixOS versions with systemd-resolved enabled and disabled (with `nvd`) show me that `openresolv` gets added when systemd-resolved is disabled.
```console
$ nvd diff /nix/var/nix/profiles/system-3{4,5}-link
<<< /nix/var/nix/profiles/system-34-link
>>> /nix/var/nix/profiles/system-35-link
Selection state changes:
[C+]  #1  openresolv  3.13.2
Added packages:
[A.]  #1  X-Restart-Triggers-resolvconf    <none>
[A.]  #2  unit-network-setup.service       <none>
[A.]  #3  unit-resolvconf.service          <none>
[A.]  #4  unit-script-network-setup-start  <none>
Removed packages:
[R.]  #1  X-Restart-Triggers-systemd-resolved  <none>
[R.]  #2  etc-systemd-resolved.conf            <none>
[R.]  #3  unit-systemd-resolved.service        <none>
Closure size: 1382 -> 1383 (25 paths added, 24 paths removed, delta +1, disk usage +3.0KiB).
```
