From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Sun, 03 Dec 2023 13:16:47 +0000
Message-ID: <271427.rc1413077758@nixpkgs.nixlore.dev>
In-Reply-To: <271427.r1761211230@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.r1761211230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1413077758
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/librenms-agent/default.nix b/pkgs/servers/monitoring/librenms-agent/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "f6d6ff5b88bd47e738754fe72c4a4e5eb4e78d08";
> +    sha256 = "sha256-b62xkwJ09BQe/XRXZqnOr5JUpLjLIqYRETr/wTim/h4="; # there are no releases/tags, the version is hardcoded into the script.
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m 0750 check_mk_agent $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm755 check_mk_agent $out/bin
    
    runHook postInstall
  '';
```
