From: "richiejp" <richiejp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Sat, 07 Jun 2025 10:45:44 +0000
Message-ID: <406393.rc2133741219@nixpkgs.nixlore.dev>
In-Reply-To: <406393.rc2131989416@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev> <406393.rc2131989416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#discussion_r2133741219
X-GitHub-Login: richiejp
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

OK, thanks
