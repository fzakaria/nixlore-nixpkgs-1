From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 24 Dec 2024 08:25:27 +0000
Message-ID: <367229.rc1896533616@nixpkgs.nixlore.dev>
In-Reply-To: <367229.patch.dd33ae51e1fc@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.patch.dd33ae51e1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1896533616
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -271,14 +295,37 @@ let
> [...]
> +        # For the getconf command
> +        darwin.system_cmds
> +      ];
> +
> +    checkTarget = "test";
> +    preCheck = ''
> +      export TERMINFO="${ncurses}/share/terminfo"
> +    '';

```suggestion
    preCheck = ''
      export TERMINFO="${ncurses}/share/terminfo"
      runHook checkPhase
    '';
```

This provides a best practice in nix by running the checkPhase
