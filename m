From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdf-over: init at 4.4.6
Date: Fri, 13 Jun 2025 14:09:09 +0000
Message-ID: <416443.rc2145184306@nixpkgs.nixlore.dev>
In-Reply-To: <416443.patch.934296585c0e@nixpkgs.nixlore.dev>
References: <416443@nixpkgs.nixlore.dev> <416443.patch.934296585c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416443#discussion_r2145184306
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf-over/package.nix b/pkgs/by-name/pd/pdf-over/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    echo oida
> +
> +    ls -alh . pdf-over-gui pdf-over-build pdf-over-gui/target pdf-over-signer pdf-over-build
> +
> +    install -Dt $out/share/pdf-over pdf-over-build/pdf-over_linux-x86_64.jar
> +
> +    makeWrapper ${lib.getExe jre} $out/bin/pdf-over --add-flags "-jar $out/share/pdf-over/pdf-over_linux-x86_64.jar"

```suggestion
    makeWrapper ${lib.getExe jre} $out/bin/pdf-over \
      --add-flags "-jar $out/share/pdf-over/pdf-over_linux-x86_64.jar" \
      --set GDK_BACKEND x11,wayland
```
