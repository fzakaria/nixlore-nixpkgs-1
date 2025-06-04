From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Wed, 04 Jun 2025 12:04:13 +0000
Message-ID: <406393.rc2126434377@nixpkgs.nixlore.dev>
In-Reply-To: <406393.patch.373441ecfe92@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev> <406393.patch.373441ecfe92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#discussion_r2126434377
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  # needs to be added to your configuration.nix
> +  postInstall = ''
> +    mv $out/bin/VoxInput $out/bin/${pname}_tmp ; mv $out/bin/${pname}_tmp $out/bin/${pname}
> +    wrapProgram $out/bin/${pname} \
> +      --prefix PATH : ${lib.makeBinPath [ dotool ]} \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libpulseaudio ]}"
> +    mkdir -p $out/lib/udev/rules.d
> +    echo 'KERNEL=="uinput", GROUP="input", MODE="0620", OPTIONS+="static_node=uinput"' > $out/lib/udev/rules.d/99-voxinput.rules

do not use pname in steps at all. if somebody decides to override the pname downstream, it will break the build for them.
