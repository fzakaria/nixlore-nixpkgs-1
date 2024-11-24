From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zenity - Gdk-Message: 17:02:38.640: Error 71 (Protocol error) dispatching to Wayland display.
Date: Sun, 24 Nov 2024 22:56:41 +0000
Message-ID: <358827.c2496304355@nixpkgs.nixlore.dev>
In-Reply-To: <358827@nixpkgs.nixlore.dev>
References: <358827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358827#issuecomment-2496304355
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I used `nix-store` to get the store path for the GTK library being used by Zenity, and then I looked for other packages using that same GTK. I tested zathura, virt-manager, nwjs, and pcmanfm, and they all worked.

Then, I tested disabling GTK's use of Wayland by unsetting the `WAYLAND_DISPLAY` environment variable. This caused Zenity to work. I used `hyprctl` to confirm that this instance of Zenity was using Xwayland.

![wayland](https://github.com/user-attachments/assets/1a5e147f-9fee-458d-baaa-a09f4fc7e6c0)
