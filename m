From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Sat, 14 Dec 2024 19:30:01 +0000
Message-ID: <365218.rc1885365128@nixpkgs.nixlore.dev>
In-Reply-To: <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1885365128
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,312 @@
> [...]
> +        # IPv4 local connections:
> +        host    all    all    127.0.0.1/32    trust
> +        # IPv6 local connections:
> +        host    all    all    ::1/128         trust
> +        # Local socket connections:
> +        local   all    all                    trust
> +      '';
> +      extraPlugins = with pkgs.postgresql16Packages; [ pgjwt ];

```suggestion
      extraPlugins = [ pkgs.postgresql16Packages.pgjwt ];
```
No need for `with` in singleton lists.
