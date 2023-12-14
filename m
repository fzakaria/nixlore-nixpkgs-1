From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.system-monitor-next: Patch to fix runtime errors
Date: Thu, 14 Dec 2023 05:15:19 +0000
Message-ID: <274140.rc1426181597@nixpkgs.nixlore.dev>
In-Reply-To: <274140.patch.dc58efc69cc4@nixpkgs.nixlore.dev>
References: <274140@nixpkgs.nixlore.dev> <274140.patch.dc58efc69cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274140#discussion_r1426181597
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch
> @@ -0,0 +1,50 @@
> [...]
> ++            return info.get_attribute_boolean(Gio.FILE_ATTRIBUTE_UNIX_IS_MOUNTPOINT);
> ++        } catch (e) {
> ++            if (e.matches(Gio.IOErrorEnum, Gio.IOErrorEnum.NOT_FOUND)) {
> ++                return false;
> ++            }
> ++            throw e;
> ++        }
> +     }

Sent this part upstream:

- mgalgs/gnome-shell-system-monitor-applet#59
