From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Thu, 18 Jan 2024 23:13:27 +0000
Message-ID: <281814.rc1458072212@nixpkgs.nixlore.dev>
In-Reply-To: <281814@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#discussion_r1458072212
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/bsync/default.nix b/pkgs/applications/networking/sync/bsync/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash   = "sha256-k25MjLis0/dp1TTS4aFeJZq/c0T01LmNcWtC+dw/kKY=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bsync $out/bin
> +    chmod +x $out/bin/bsync
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm555 bsync -t $out/bin
    runHook postInstall
  '';
```
