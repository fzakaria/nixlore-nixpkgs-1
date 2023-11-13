From: "elijahimmer" <elijahimmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reorganizing Wayland specific NixOS modules
Date: Mon, 13 Nov 2023 03:32:51 +0000
Message-ID: <267134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267134
X-GitHub-Login: elijahimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS Modules for Wayland are very unorganized, and have no clear structure for where to place them.

Currently, the `nixos/modules/services/X11` folder has taken more of the place for all desktop environments, such as this PR for cosmic (#267099 ) which has no X11 support.

I can think of two main ways of organizing this. Either creating a separate folder in services for all desktops (like `nixos/modules/services/graphical`, or to separate technologies better move all Wayland desktops to a `nixos/modules/services/Wayland/desktops` or similar folder.

I personally think we should go for the second option, and keep the `nixos/modules/services/X11` for X11 specific tools, window managers, desktops, etc. and create another folder `nixos/modules/services/Wayland` for Wayland specific things. This should again be followed when eventually some technology will come and replace Wayland.

If we go the second route, more discussion needs to take place on where to place desktops with X11 and Wayland support.

With the Linux desktop world moving to Wayland, it will be important to show where these modules should be placed and just be able to clean up the Wayland specific services, as they have been placed fairly loosely.

(I saw no guidelines on where to propose something like this, so I hope that this is where it should be, if not please tell me and I can do whatever is needed to this idea looked it)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267134
