From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Thu, 08 May 2025 02:25:07 +0000
Message-ID: <405028.rc2078782817@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2078782817
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
> @@ -1,28 +1,136 @@
> [...]
> +            Exec=artisan %U
> +            TryExec=artisan
> +            Icon=artisan
> +            Terminal=false
> +            Type=Application
> +            Categories=Utility;
> +            MimeType=application/x-artisan-alog;application/x-artisan-alrm;application/x-artisan-apal;application/x-artisan-aset;application/x-artisan-wg;application/x-artisan-athm;
> +            EOF

```suggestion
          EOF
```

The indentation in this heredoc causes the following makeWrapper code to be disabled and included in the desktop file.

```console
> nix build .#artisan && result/share/applications/artisan.desktop
  [Desktop Entry]
  Name=Artisan
  Comment=Visual scope for coffee roasters
  Exec=artisan %U
  TryExec=artisan
  Icon=artisan
  Terminal=false
  Type=Application
  Categories=Utility;
  MimeType=application/x-artisan-alog;application/x-artisan-alrm;application/x-artisan-apal;application/x-artisan-aset;application/x-artisan-wg;application/x-artisan-athm;
  EOF

# Create wrapper script
makeWrapper /nix/store/fvbyrhvhfvx16lwgvjlhyspqhrgxpjij-python3-3.12.10-env/bin/python /nix/store/8cvym9r3ya9azh6kr8kbi5bv41qs989n-artisan-3.1.4/bin/artisan   --add-flags "-O /nix/store/8cvym9r3ya9azh6kr8kbi5bv41qs989n-artisan-3.1.4/share/artisan/artisan.py"   --set PYTHONPATH ":/nix/store/8cvym9r3y
a9azh6kr8kbi5bv41qs989n-artisan-3.1.4/share/artisan/artisan.py"   --set QT_QPA_PLATFORM xcb   --prefix PATH : /nix/store/l1xb0id37h7jdpjqrrwgciwf9rk6zlxy-libusb-1.0.28/bin   --prefix LD_LIBRARY_PATH : /nix/store/67l05a3rrfbmgch8zjpvrdf7n9rwiak7-libphidget22-1.22.20250324/lib:/nix/store/imri6x4j2wbfp
lrcglz3cf1wafdxlx8c-libphidget22extra-1.22.20250324/lib
```
