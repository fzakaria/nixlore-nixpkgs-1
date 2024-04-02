From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Tue, 02 Apr 2024 11:31:00 +0000
Message-ID: <269518.c2031766604@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-2031766604
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @TomaSajt can you please point me to some NixOS documentation on how to use this locally until it is available in unstable?

Well, I asked around the Matrix chat a week ago, but nobody mentioned a really easy way.

I usually just create a `mouse-actions-module.nix` file in my configuration directory, copy over the PR contents, and rename the module from `programs.mouse-actions` to `programs.mouse-actions-dev` (all 2 places) to avoid naming conflicts. Then include the file in my configuration using `imports = [ ./mouse-actions-module.nix ];`.

Now you can do
`programs.mouse-actions-dev.enable = true;` to install the program
and also do
`programs.mouse-actions-dev.autorun = true;` to enable it to launch at startup. You'll need to restart your PC/session beforehand, probably.

If you also want to use `mouse-actions-gui`, you can either create some kind of overlay (any way you want to or are able to), and set
`programs.mouse-actions-dev.package = pkgs.mouse-actions-gui;`

Or you could copy the derivation into a new `mouse-actions-gui.nix` file in your configuration (you'll need to copy the udev rules file too) and do `programs.mouse-actions-dev.package = pkgs.callPackage ./mouse-actions-gui.nix { };`
