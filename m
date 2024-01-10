From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Wed, 10 Jan 2024 03:40:00 +0000
Message-ID: <279488.rc1446846595@nixpkgs.nixlore.dev>
In-Reply-To: <279488.patch.fbe398d402a0@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev> <279488.patch.fbe398d402a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#discussion_r1446846595
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/ebpf-usb/package.nix b/pkgs/by-name/eb/ebpf-usb/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 ebpf-usb.py $out/bin/ebpf-usb
> +    substituteInPlace $out/bin/ebpf-usb --replace \
> +      '#!/usr/bin/env -S python3 -u' '#!/usr/bin/env python3'
> +    runHook postInstall
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace $out/bin/ebpf-usb.py \
      --replace '#!/usr/bin/env -S python3 -u' '#!/usr/bin/env python3'
  '';

  installPhase = ''
    runHook preInstall
    install -Dm755 ebpf-usb.py $out/bin/ebpf-usb
    runHook postInstall
  '';
```
