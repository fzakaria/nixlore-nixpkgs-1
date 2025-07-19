From: "sbpro86" <sbpro86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Settings no longer shows the Remote Desktop settings
Date: Sat, 19 Jul 2025 23:53:37 +0000
Message-ID: <361163.c3092636927@nixpkgs.nixlore.dev>
In-Reply-To: <361163@nixpkgs.nixlore.dev>
References: <361163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361163#issuecomment-3092636927
X-GitHub-Login: sbpro86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, imperative modification of system-wide systemd services will not work on NixOS. In this case, the following NixOS option might help.
> 
>     systemd.services.gnome-remote-desktop = {
>       wantedBy = [ "graphical.target" ];
>     };

@jtojnar 

The **desktop sharing** mode is working but not the **Remote login** and the `gnome-remote-desktop` service is stopping when the user is logged out while it should be active for the **remote login** mode.

Anyway thanks for the trick.
