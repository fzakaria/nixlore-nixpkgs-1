From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprprop: init at 1.0-20230314
Date: Wed, 31 Jan 2024 23:17:44 +0000
Message-ID: <278114.rc1473600515@nixpkgs.nixlore.dev>
In-Reply-To: <278114.patch.0e599cff3188@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev> <278114.patch.0e599cff3188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114#discussion_r1473600515
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprprop/package.nix b/pkgs/by-name/hy/hyprprop/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    export PREFIX="$out"
> +    make install
> +
> +    wrapProgram "$out/bin/hyprprop" \
> +      --prefix PATH : "$out/bin:${lib.makeBinPath [ socat jq slurp hyprland hyprevents ]}"
> +
> +    runHook postInstall
> +  '';

```suggestion
  makeFlags = [
    "PREFIX=$(out)"
  ];

  postInstall = ''
    wrapProgram "$out/bin/hyprprop" \
      --prefix PATH : "$out/bin:${lib.makeBinPath [ socat jq slurp hyprland hyprevents ]}"
  '';
```
