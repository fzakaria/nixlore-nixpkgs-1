From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmpp-bridge: init at 0.6.0
Date: Thu, 30 Nov 2023 15:10:43 +0000
Message-ID: <268002.rc1410818782@nixpkgs.nixlore.dev>
In-Reply-To: <268002.patch.5b8f923cab93@nixpkgs.nixlore.dev>
References: <268002@nixpkgs.nixlore.dev> <268002.patch.5b8f923cab93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268002#discussion_r1410818782
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmpp-bridge/package.nix b/pkgs/by-name/xm/xmpp-bridge/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    libstrophe
> +  ];
> +
> +  # Makefile is hardcoded to install to /usr, install manually
> +  installPhase = ''
> +    install -D -m 0755 build/xmpp-bridge "$out/bin/xmpp-bridge"
> +    install -D -m 0644 xmpp-bridge.1     "$out/share/man/man1/xmpp-bridge.1"
> +  '';

```suggestion
  installPhase = ''
    runHook  preInstall

    install -D -m 0755 build/xmpp-bridge "$out/bin/xmpp-bridge"
    installManPage xmpp-bridge.1
    
    runHook postInstall
  '';
```
