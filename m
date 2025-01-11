From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 11 Jan 2025 12:51:51 +0000
Message-ID: <368017.rc1912025569@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1912022515@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1912022515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1912025569
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "Open source gamepad-native game launcher and overlay";
> +    homepage = "https://github.com/ShadowBlip/OpenGamepadUI";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;

It compiles on aarch64-linux, but it generates an x86_64-linux executable:

```
$ file /nix/store/*-opengamepadui-0.35.4/share/opengamepadui/opengamepad-ui.x86_64
/nix/store/0x13bbsy7jik93kh1ilkx5w2chf6sjx2-opengamepadui-0.35.4/share/opengamepadui/opengamepad-ui.x86_64: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 5.15.0, stripped
```
