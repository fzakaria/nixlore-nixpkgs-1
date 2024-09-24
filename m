From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libedgetpu: init at 0-unstable-2024-03-14
Date: Tue, 24 Sep 2024 09:22:27 +0000
Message-ID: <343786.rc1772981102@nixpkgs.nixlore.dev>
In-Reply-To: <343786.patch.197de6a90d78@nixpkgs.nixlore.dev>
References: <343786@nixpkgs.nixlore.dev> <343786.patch.197de6a90d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343786#discussion_r1772981102
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libedgetpu/package.nix b/pkgs/by-name/li/libedgetpu/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp out/direct/k8/libedgetpu.so.1.0 $out/lib
> +    ln -s $out/lib/libedgetpu.so.1.0 $out/lib/libedgetpu.so.1
> +    mkdir -p $out/lib/udev/rules.d
> +    cp debian/edgetpu-accelerator.rules $out/lib/udev/rules.d/99-edgetpu-accelerator.rules
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm555 out/direct/k8/libedgetpu.so.1.0 -t $out/lib
    ln -s $out/lib/libedgetpu.so.1.0 $out/lib/libedgetpu.so.1
    install -Dm444 debian/edgetpu-accelerator.rules $out/lib/udev/rules.d/99-edgetpu-accelerator.rules
    runHook postInstall
  '';
```
