From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Proxy-ns package and services.networking.proxy-ns
Date: Mon, 23 Jun 2025 01:50:05 +0000
Message-ID: <416571.rc2160586353@nixpkgs.nixlore.dev>
In-Reply-To: <416571.patch.755251f687d0@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev> <416571.patch.755251f687d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571#discussion_r2160586353
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      description = "Linux-specific command-line tool that can force any program to use your SOCKS5 proxy server.";
> +      mainProgram = "proxy-ns";
> +      homepage = "https://github.com/OkamiW/proxy-ns";
> +      license = with lib.licenses; [ gpl3Plus ];
> +    };
> +  };
> +in
> +proxyns

```suggestion

buildGoModule (finalAttrs: {
    name = "proxy-ns";
    version = "2.2.2";

    src = fetchFromGitHub {
      owner = "OkamiW";
      repo = "proxy-ns";
      rev = "v${finalAttrs.version}";
      hash = "sha256-km+Rd3oXeyOX7wCoLL9f67AU/AVZTuGlvU0jtgTvgJE=";
    };
    
    vendorHash = null;

    ldflags = [
      "-s"
      "-w"
    ];

    env.CGO_ENABLED = 0;

    meta = {
      description = "Linux-specific command-line tool that can force any program to use your SOCKS5 proxy server";
      mainProgram = "proxy-ns";
      homepage = "https://github.com/OkamiW/proxy-ns";
      license = with lib.licenses; [ gpl3Plus ];
    };
})
```
