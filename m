From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Sun, 22 Dec 2024 14:18:18 +0000
Message-ID: <367229.rc1894948226@nixpkgs.nixlore.dev>
In-Reply-To: <367229.patch.dd33ae51e1fc@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.patch.dd33ae51e1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1894948226
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -271,14 +288,41 @@ let
> [...]
>      checkPhase = ''
> +      runHook preCheck
> +
> +      export TERMINFO="${ncurses}/share/terminfo"
>        make test
> +
> +      runHook postCheck
> +    '';

```suggestion
    checkTarget = "test";
    preCheck = ''
      export TERMINFO="${ncurses}/share/terminfo"
    '';
```
