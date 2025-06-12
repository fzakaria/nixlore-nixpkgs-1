From: "make-42" <make-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_packet:_0.4.0_=E2=86=92_0.5.1?=
Date: Thu, 12 Jun 2025 20:37:56 +0000
Message-ID: <416076.rc2143616738@nixpkgs.nixlore.dev>
In-Reply-To: <416076.patch.aa439f51d043@nixpkgs.nixlore.dev>
References: <416076@nixpkgs.nixlore.dev> <416076.patch.aa439f51d043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416076#discussion_r2143616738
X-GitHub-Login: make-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
> @@ -59,8 +60,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      libadwaita
>      pango
> +    python3Packages.wrapPython
>    ];
>  
> +  postFixup = ''
> +    buildPythonPath ${python3Packages.dbus-python}
> +    patchPythonScript $out/share/packet/plugins/packet_nautilus.py

Try adding before patchPythonScript:
```
    substituteInPlace $out/share/packet/plugins/packet_nautilus.py \
      --replace-fail 'locale_dirs: List[Path | None] = [None]' \
                'locale_dirs: List[Path | None] = [Path("'"$out"'/share/locale"), None]'
```           
     
This will fix your problem with i18n, albeit in a kinda ugly way...

![image](https://github.com/user-attachments/assets/60cdc07f-d43f-4632-9536-02126b970bed)
