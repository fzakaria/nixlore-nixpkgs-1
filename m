From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Tue, 10 Jun 2025 19:05:43 +0000
Message-ID: <406393.rc2138595509@nixpkgs.nixlore.dev>
In-Reply-To: <406393.patch.373441ecfe92@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev> <406393.patch.373441ecfe92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#discussion_r2138595509
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    + lib.optionalString stdenv.hostPlatform.isLinux ''
> +      wrapProgram $out/bin/voxinput \
> +        --prefix PATH : ${lib.makeBinPath [ dotool ]}
> +      mkdir -p $out/lib/udev/rules.d
> +      echo 'KERNEL=="uinput", GROUP="input", MODE="0620", OPTIONS+="static_node=uinput"' > $out/lib/udev/rules.d/99-voxinput.rules
> +    '';
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isElf ''

```suggestion
  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
```

sorry for the confusion, since we are only wrapping on Linux, this should be only applicable to Linux as well.
