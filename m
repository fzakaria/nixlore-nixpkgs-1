From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lightdm: lightdm.greeters.pantheon core dumps
Date: Fri, 18 Apr 2025 08:43:33 +0000
Message-ID: <399648.c2814939226@nixpkgs.nixlore.dev>
In-Reply-To: <399648@nixpkgs.nixlore.dev>
References: <399648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399648#issuecomment-2814939226
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since [no coredumps happen on `nixosTests.pantheon`](https://hydra.nixos.org/build/295225914/log), which contains tests for the Pantheon greeter, do you mind comparing your NixOS setup with the Pantheon [module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/pantheon.nix), to see which configuration is missing? Backtrace (ideally [with debug symbols](https://wiki.nixos.org/wiki/Debug_Symbols#NixOS)) and journals will also be helpful here.

Edit: Finally got around to try this on Xfce, in my case the crash happens at [`greeter_compositor_background_source_constructor`](https://github.com/elementary/greeter/blob/4b15cc08eef3d0cf433a9c164bf517d73ea1347a/compositor/Background/BackgroundSource.vala#L42). We have `elementary-gsettings-schemas` in Pantheon that covers gala's gschema.
