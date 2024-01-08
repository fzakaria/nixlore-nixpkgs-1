From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Mon, 08 Jan 2024 01:59:37 +0000
Message-ID: <279488.rc1444121154@nixpkgs.nixlore.dev>
In-Reply-To: <279488.r1807944383@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev> <279488.r1807944383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#discussion_r1444121154
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ebpf-usb/default.nix b/pkgs/os-specific/linux/ebpf-usb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  pythonVersion = lib.versions.majorMinor python3Packages.python.version;
> +  bccVersion = bcc.version;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ebpf-usb.py $out/bin/ebpf-usb
> +    chmod +x $out/bin/ebpf-usb

```suggestion
    install -Dm755 ebpf-usb.py $out/bin/ebpf-usb
```
