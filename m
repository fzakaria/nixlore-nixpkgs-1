From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Mon, 08 Jan 2024 02:09:15 +0000
Message-ID: <279488.rc1444123172@nixpkgs.nixlore.dev>
In-Reply-To: <279488@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#discussion_r1444123172
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ebpf-usb/default.nix b/pkgs/os-specific/linux/ebpf-usb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pythonVersion = lib.versions.majorMinor python3Packages.python.version;
> +  bccVersion = bcc.version;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ebpf-usb.py $out/bin/ebpf-usb
> +    chmod +x $out/bin/ebpf-usb
> +    BCC_SITE_PACKAGES=${bcc}/lib/python${pythonVersion}/site-packages/bcc-${bccVersion}-py${pythonVersion}.egg

```suggestion
    BCC_SITE_PACKAGES=${bcc}/lib/python${pythonVersion}/site-packages/bcc-${bcc.version}-py${pythonVersion}.egg
```
