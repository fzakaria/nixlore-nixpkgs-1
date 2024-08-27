From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Tue, 27 Aug 2024 18:17:16 +0000
Message-ID: <337490.rc1733327987@nixpkgs.nixlore.dev>
In-Reply-To: <337490.rc1733266674@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.rc1733266674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1733327987
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgs.which # removes comp warning
> +  ];
> +
> +  buildInputs = [
> +    pkgs.fzf # enables fuzzy finding

Wouldn't be blocking, but maybe something like this would work?

```nix
postPatch = ''
  substituteInPlace src/shell.c \
    --replace-fail "fzf" "${lib.getExe fzf}"
'';
```
We'd really only need to patch [line 180](https://github.com/homerours/jumper/blob/d4edf1438df239fd97c594054337e7f69e594da2/src/shell.c#L180).
