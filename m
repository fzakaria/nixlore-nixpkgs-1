From: "samh" <samh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Fri, 13 Feb 2026 18:07:41 +0000
Message-ID: <422331.c3898587982@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-3898587982
X-GitHub-Login: samh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS 25.11 with KDE Plasma 6 using Wayland (in my case I'm using LightDM display manager instead of SDDM). I don't have a permanent fix or a cause figured out, but I was able to temporarily fix it in my situation with this command.

By the way, someone mentioned it happening after a live Home Manager switch; I also do that, so it could be related, but I haven't been able to test yet to confirm.

# Prerequisite: Find VT Number

To get the tty number, use `loginctl` to list sessions, then pass the session ID (e.g. "3"; that ID should also be in the `$XDG_SESSION_ID` environment variable) to `loginctl show-session`:
```sh
loginctl show-session 3
```
The tty number is the `VTNr` value ("2" in my example, so `/dev/tty2`).

# Before
```
> sudo kbd_mode -C "/dev/tty2"
The keyboard is in Unicode (UTF-8) mode
```

This "Unicode" mode seems to be the problem.

# Command to Change the Mode

```sh
sudo kbd_mode -f -d -C /dev/tty$VT
# In my case VT was "2", so I ran "sudo kbd_mode -f -d -C /dev/tty2"
```

# After
```
> sudo kbd_mode -C /dev/tty2  
The keyboard is in Disabled mode, perhaps you are using a graphical environment?
```
