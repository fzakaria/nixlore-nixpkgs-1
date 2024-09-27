From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlock: init at 1.0.0
Date: Fri, 27 Sep 2024 17:33:31 +0000
Message-ID: <344896.rc1778944455@nixpkgs.nixlore.dev>
In-Reply-To: <344896.patch.c6e762d37c9d@nixpkgs.nixlore.dev>
References: <344896@nixpkgs.nixlore.dev> <344896.patch.c6e762d37c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344896#discussion_r1778944455
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlock/package.nix b/pkgs/by-name/tl/tlock/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    mainProgram = pname;
> +    license = licenses.mit;
> +    homepage = "https://github.com/eklairs/tlock";
> +    description = "Two-Factor Authentication Tokens Manager in Terminal";
> +    changelog = "https://github.com/eklairs/tlock/releases/tag/v${version}";
> +    maintainers = with maintainers; [ eklairs ];

```suggestion
    maintainers = with maintainers; [ eklairs ];
    platforms = lib.platforms.PLATFORM
```
Where `PLATFORM` is `linux`, `darwin`, `unix`, or something more exotic. If it's just x86_64 Linux, for instance, use `platforms = [ "x86_64-linux" ];`.
