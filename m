From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-user: add options to enable/modify PATH
Date: Sun, 15 Jun 2025 07:44:11 +0000
Message-ID: <416896.c2973566211@nixpkgs.nixlore.dev>
In-Reply-To: <416896@nixpkgs.nixlore.dev>
References: <416896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416896#issuecomment-2973566211
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses workarounds like what the hyprland team has done: https://github.com/NixOS/nixpkgs/blob/09879a452b37bb07d02599a247cd22aa87b8e864/nixos/modules/programs/wayland/hyprland.nix#L92-L97

While there's nothing wrong with the above example, overriding it to add another path like `%h/.nix-profile/bin` (created by home-manager) becomes difficult. COSMIC requires adding `PATH` to the `DefaultEnvironment` of user session of systemd too. This would unify the approach and each module can add/remove the paths they see fit.

Pinging @JohnTitor in case this PR gets merged.
