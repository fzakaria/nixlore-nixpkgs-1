From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.displayManager.defaultSession does not work with gdm when using hyprland or sway
Date: Tue, 20 Aug 2024 16:27:29 +0000
Message-ID: <334404.c2299269814@nixpkgs.nixlore.dev>
In-Reply-To: <334404@nixpkgs.nixlore.dev>
References: <334404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334404#issuecomment-2299269814
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure GDM and hyprland are built from the same revision of Nixpkgs. GDM will not consider desktop entries that it cannot start due to i.e. a mesa version mismatch and start the next desktop session in the list that it is able to start. If there are no other sessions, it will segfault.

If you nixos-rebuild swtich or test, it can happen that the desktops are updated but an old version of GDM is still running that is built against an older Mesa (it does not get restarted during activation in order to not kill your session).

It's also common for people to be using desktop sessions from home-manager, neglecting to update it at the same time as their NixOS. 

If a staging-next merge happened in your channel update, you should ideally `nixos-rebuild boot` and then reboot rather than switching in order to avoid issues like this.
