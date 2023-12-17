From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] angie: init at 1.4.0
Date: Sun, 17 Dec 2023 12:57:20 +0000
Message-ID: <268806.rc1429152354@nixpkgs.nixlore.dev>
In-Reply-To: <268806.patch.c580ebee409e@nixpkgs.nixlore.dev>
References: <268806@nixpkgs.nixlore.dev> <268806.patch.c580ebee409e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268806#discussion_r1429152354
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/angie/console-light.nix b/pkgs/servers/http/angie/console-light.nix
> @@ -0,0 +1,44 @@
> [...]
> +  outputs = [ "out" "doc" ];
> +
> +  nativeBuildInputs = [ brotli ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall
```
