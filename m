From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify window can't be resized/interacted with
Date: Tue, 26 Dec 2023 06:04:26 +0000
Message-ID: <269790.c1869283228@nixpkgs.nixlore.dev>
In-Reply-To: <269790@nixpkgs.nixlore.dev>
References: <269790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269790#issuecomment-1869283228
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the unnecessary noise. ~It seems I just forgot that I patched the desktop file to force a device scale factor of 2 (because at the time spotify didn't detect the device scale properly), using the upstream desktop file unchanged fixes the problem for me.~ Additionally, I also currently use spotify not via the system packages, but via home-manager user packages (using the package from system nixpkgs though).

*Edit, to avoid more emails/notifications:* I use a patched version of the nixpkgs provided desktop file that adds `--force-device-scale-factor 2` to the `Exec` property, because spotify doesn't detect device scale properly. Without that, the window is scaled correctly somehow, but the contents are scaled up instead of being rendered with the right device pixel to logical pixel ratio. With the device scale factor being forced I only get the upper left quarter of the window with the wonky hitboxes, without the change I get a blurry correctly sized window with correct hitboxes. Running spotify from the command line in a terminal emulator, `--force-device-scale-factor 2` just gets ignore completely. So whether or not I add that parameter on the command line it results in blurry window contents, but without the window/hitbox scaling issues
