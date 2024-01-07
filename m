From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: Random crashes since upgrading to 23.11
Date: Sun, 07 Jan 2024 15:04:42 +0000
Message-ID: <274999.c1880084266@nixpkgs.nixlore.dev>
In-Reply-To: <274999@nixpkgs.nixlore.dev>
References: <274999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274999#issuecomment-1880084266
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I don't think I can actually help fix such issue since I don't know much other than packaging, though Pantheon runs fine for me so far. Some random thing I can think of so far

1. Did `systemctl status bamfdaemon.service --user` failed?
2. Any Pantheon stuff in `coredumpctl`? Then follow https://discourse.nixos.org/t/how-to-investigate-gnome-crashing/19726/2 to get a backtrace
   - For projects written in Vala, you will need overriding the package with `VALAFLAGS = "-g";` to get correct line numbers.
3. If you see criticals, to trigger a core dump when criticals appear you can set `G_DEBUG=fatal-criticals`, then go back to step 2

And after getting a backtrace with debug symbols, and if you see lines pointing to mutter's source files, you can probably check which commit later touches those lines and try to backport it to the mutter Pantheon uses and see how it goes
