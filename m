From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Fri, 16 May 2025 04:15:49 +0000
Message-ID: <406393.rc2092289350@nixpkgs.nixlore.dev>
In-Reply-To: <406393.rc2092285984@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev> <406393.rc2092285984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#discussion_r2092289350
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    libpulseaudio
> +    dotool
> +  ];
> +
> +  # To take advantage of the udev rule something like `services.udev.packages = [ nixpkgs.voxinput ]`
> +  # needs to be added to your configuration.nix
> +  postInstall = ''
> +    mv $out/bin/VoxInput $out/bin/voxinput

```suggestion
    mv $out/bin/VoxInput $out/bin/voxinput_tmp ; mv $out/bin/voxinput_tmp $out/bin/voxinput
```

Or this may be better considering reproducibility?
