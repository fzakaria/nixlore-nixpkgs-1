From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Sat, 07 Jun 2025 12:08:46 +0000
Message-ID: <406393.rc2133787732@nixpkgs.nixlore.dev>
In-Reply-To: <406393.patch.373441ecfe92@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev> <406393.patch.373441ecfe92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#discussion_r2133787732
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    mv $out/bin/VoxInput $out/bin/voxinput_tmp ; mv $out/bin/voxinput_tmp $out/bin/voxinput
> +    wrapProgram $out/bin/voxinput \
> +      --prefix PATH : ${lib.makeBinPath [ dotool ]}
> +    mkdir -p $out/lib/udev/rules.d
> +    echo 'KERNEL=="uinput", GROUP="input", MODE="0620", OPTIONS+="static_node=uinput"' > $out/lib/udev/rules.d/99-voxinput.rules
> +  '';
> +
> +  postFixup = ''

```suggestion
  postFixup = lib.optionalString stdenv.targetPlatform.isElf ''
```

Should be guarded
