From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Fri, 06 Jun 2025 11:00:06 +0000
Message-ID: <406393.rc2131989416@nixpkgs.nixlore.dev>
In-Reply-To: <406393.patch.373441ecfe92@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev> <406393.patch.373441ecfe92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#discussion_r2131989416
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  # To take advantage of the udev rule something like `services.udev.packages = [ nixpkgs.voxinput ]`
> +  # needs to be added to your configuration.nix
> +  postInstall = ''
> +    mv $out/bin/VoxInput $out/bin/voxinput_tmp ; mv $out/bin/voxinput_tmp $out/bin/voxinput
> +    wrapProgram $out/bin/voxinput \
> +      --prefix PATH : ${lib.makeBinPath [ dotool ]} \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libpulseaudio ]}"

Nixpkgs is trying to move away from `LD_LIBRARY_PATH` and hacks like this.

I wonder if an alternative could be considered.

Try something like https://github.com/NixOS/nixpkgs/commit/1eb9538746a469baafb4736110b43612ca6ca767

see postFixup.
