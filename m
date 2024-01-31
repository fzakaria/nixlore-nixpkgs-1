From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprprop: init at 1.0-20230314
Date: Wed, 31 Jan 2024 23:11:19 +0000
Message-ID: <278114.rc1473595131@nixpkgs.nixlore.dev>
In-Reply-To: <278114.patch.265c2d8fd89e@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev> <278114.patch.265c2d8fd89e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114#discussion_r1473595131
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprevents/package.nix b/pkgs/by-name/hy/hyprevents/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    export PREFIX="$out"
> +    make install
> +
> +    wrapProgram "$out/bin/hyprevents" \
> +      --prefix PATH : "$out/bin:${lib.makeBinPath [ hyprland ]}"
> +
> +    runHook postInstall
> +  '';

```suggestion
  makeFlags = [
    "PREFIX=$(out)"
  ];
  
  postInstall = ''
    wrapProgram "$out/bin/hyprevents" \
      --prefix PATH : "$out/bin:${lib.makeBinPath [ hyprland ]}"
  '';
```
