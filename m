From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Tue, 09 Jan 2024 05:21:37 +0000
Message-ID: <279488.rc1445637558@nixpkgs.nixlore.dev>
In-Reply-To: <279488.patch.fbe398d402a0@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev> <279488.patch.fbe398d402a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#discussion_r1445637558
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/ebpf-usb/package.nix b/pkgs/by-name/eb/ebpf-usb/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pythonVersion = lib.versions.majorMinor python3Packages.python.version;
> +  in
> +  ''
> +    install -Dm755 ebpf-usb.py $out/bin/ebpf-usb
> +    BCC_SITE_PACKAGES=${bcc}/lib/python${pythonVersion}/site-packages/bcc-${bcc.version}-py${pythonVersion}.egg
> +    wrapProgram $out/bin/ebpf-usb \
> +      --prefix PYTHONPATH : $PYTHONPATH:$BCC_SITE_PACKAGES
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 ebpf-usb.py $out/bin/ebpf-usb
    substituteInPlace $out/bin/ebpf-usb --replace \
      '#!/usr/bin/env -S python3 -u' '#!/usr/bin/env python3'
    runHook postInstall
  '';
```

wrapPythonPrograms will get called in the postFixup but the arguments are preventing that, so remove them and use env variables to set unbuffered input.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md
