From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alpaca-proxy: init at 2.0.9
Date: Sun, 04 Aug 2024 17:49:56 +0000
Message-ID: <332058.rc1703321928@nixpkgs.nixlore.dev>
In-Reply-To: <332058.patch.04812261f57e@nixpkgs.nixlore.dev>
References: <332058@nixpkgs.nixlore.dev> <332058.patch.04812261f57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332058#discussion_r1703321928
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alpaca-proxy/package.nix b/pkgs/by-name/al/alpaca-proxy/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.BuildVersion=v${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/alpaca $out/bin/alpaca-proxy

A short comment explaining why this is renamed would be helpful…
```suggestion
    # executable is renamed to alpaca-proxy, to avoid collision with the alpaca python application
    mv $out/bin/alpaca $out/bin/alpaca-proxy
```
