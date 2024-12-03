From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Enable networkd by default
Date: Tue, 03 Dec 2024 11:54:52 +0000
Message-ID: <264967.rc1867584081@nixpkgs.nixlore.dev>
In-Reply-To: <264967.rc1382601164@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev> <264967.rc1382601164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967#discussion_r1867584081
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -18,6 +18,10 @@
>        into a satisfying solution regarding this problem.
>      - Updating with `nixos-rebuild boot` and rebooting is recommended, since in some rare cases the `nixos-rebuild switch` into the new generation on a live system might fail due to missing mount units.
>  
> +
> +- NixOS now uses [systemd-networkd](#opt-systemd.network.enable) as its default networking backend. With networkd, many network configurations which previously required use of [](#opt-networking.localCommands) can be expressed declaratively. Networkd's connection management is also significantly more reliable than the scripted networking implementation previously in use by default. If you wish to continue using scripted networking, set [](#opt-networking.useNetworkd) to `false`.
> +- This also means that systemd-resolved is enabled by default. Its stub resolver will bind to port 53 if it is not occupied, which may result in other DNS servers failing to start.

> The next release of systemd is supposedly majorly improving this. Looking forward to that.

Do you mean something specific? I've read the release notes and didn't find anything related to the 53 port binding.
