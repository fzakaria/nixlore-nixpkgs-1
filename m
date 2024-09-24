From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Tue, 24 Sep 2024 03:04:43 +0000
Message-ID: <341239.rc1772496062@nixpkgs.nixlore.dev>
In-Reply-To: <341239.patch.992670d21767@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.patch.992670d21767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1772496062
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    cp -r ../Linux/deb_template/usr/share/applications $out/share
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    patchelf --add-needed ${libGL}/lib/libGL.so.1 $out/bin/tacentview
> +  '';

```suggestion
  runtimeDependencies = [ libGL ];
```
