From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/,}cockpit: add branding + small fixes
Date: Fri, 05 Sep 2025 18:05:08 +0000
Message-ID: <413033.rc2325733124@nixpkgs.nixlore.dev>
In-Reply-To: <413033.patch.1caba3e5d9bd@nixpkgs.nixlore.dev>
References: <413033@nixpkgs.nixlore.dev> <413033.patch.1caba3e5d9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413033#discussion_r2325733124
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit/branding.css b/pkgs/by-name/co/cockpit/branding.css

FYI this file is mostly taken directly from upstream:

https://github.com/cockpit-project/cockpit/blob/main/src/branding/fedora/branding.css

The approach for branding they have there is that if there is files in `share/cockpit/branding/<DISTRO_ID>` then it will use it. They have some [prepackaged makefiles][1] for some common distro logos, but not NixOS, and I'm not sure it's even possible to upstream the NixOS branding since it would have to rely on a well-known path to the icons, which are only installed systemwide on desktops by default.

[1]: https://github.com/cockpit-project/cockpit/tree/main/src/branding
