From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zepp-simulator: init at 2.0.2
Date: Tue, 03 Dec 2024 11:56:25 +0000
Message-ID: <346379.rc1867586538@nixpkgs.nixlore.dev>
In-Reply-To: <346379.patch.6791b9d24963@nixpkgs.nixlore.dev>
References: <346379@nixpkgs.nixlore.dev> <346379.patch.6791b9d24963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346379#discussion_r1867586538
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zepp-simulator/package.nix b/pkgs/by-name/ze/zepp-simulator/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +    # XXX: DO NOT DO THIS
> +    # As stated by @silver.zepp, it's modified and proprietary
> +    # ===
> +    # rm -r $out/opt/simulator/resources/firmware/qemu_linux/lib/
> +    # ln -sf bin/qemu-system-arm $out/opt/simulator/resources/firmware/qemu_linux/qemu-system-arm
> +
> +    # Use system electron
> +    makeWrapper ${electron}/bin/electron $out/bin/simulator \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/simulator \
```
