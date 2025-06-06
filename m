From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Fri, 06 Jun 2025 11:03:42 +0000
Message-ID: <406393.rc2131994114@nixpkgs.nixlore.dev>
In-Reply-To: <406393.rc2131992537@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev> <406393.rc2131992537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#discussion_r2131994114
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    libpulseaudio
> +    dotool
> +  ];
> +
> +  # To take advantage of the udev rule something like `services.udev.packages = [ nixpkgs.voxinput ]`
> +  # needs to be added to your configuration.nix
> +  postInstall = ''
> +    mv $out/bin/VoxInput $out/bin/voxinput_tmp ; mv $out/bin/voxinput_tmp $out/bin/voxinput

Better approach would be to have an symbolic link

so users migrating from other distros can use `VoxInput` just fine.
