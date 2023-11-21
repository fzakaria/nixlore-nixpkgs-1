From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapzap: init at 4.5.5.2
Date: Tue, 21 Nov 2023 10:01:05 +0000
Message-ID: <268553.rc1400321071@nixpkgs.nixlore.dev>
In-Reply-To: <268553.patch.4ecb17e4cf84@nixpkgs.nixlore.dev>
References: <268553@nixpkgs.nixlore.dev> <268553.patch.4ecb17e4cf84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268553#discussion_r1400321071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  prePatch = "export HOME=$NIX_BUILD_TOP";
> +
> +  installPhase = ''
> +    python setup.py install --prefix=$out
> +    mkdir -p $out/usr/share/applications
> +    cp -R share/applications/com.rtosta.zapzap.desktop $out/usr/share/applications/com.rtosta.zapzap.desktop
> +    mkdir -p $out/usr/share/icons/hicolor/scalable/apps/
> +    cp -R share/icons/com.rtosta.zapzap.svg $out/usr/share/icons/hicolor/scalable/apps/com.rtosta.zapzap.svg

```suggestion
    install -Dm555 share/applications/com.rtosta.zapzap.desktop -t $out/share/applications/
    install -Dm555 share/icons/com.rtosta.zapzap.svg -t $out/share/icons/hicolor/scalable/
```
we can avoid the repetition here
