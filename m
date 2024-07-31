From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyviz: init at 2.0.0a2
Date: Wed, 31 Jul 2024 12:00:44 +0000
Message-ID: <331086.rc1698390071@nixpkgs.nixlore.dev>
In-Reply-To: <331086.r2209959144@nixpkgs.nixlore.dev>
References: <331086@nixpkgs.nixlore.dev> <331086.r2209959144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331086#discussion_r1698390071
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyviz/package.nix b/pkgs/by-name/ke/keyviz/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  meta = with lib; {
> +    description = "Keyviz is a free and open-source tool to visualize your keystrokes ⌨️  and 🖱️ mouse actions in real-time";
> +    homepage = "https://github.com/mulaRahul/keyviz";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ Cyberczy ];
> +    mainProgram = "keyviz";
> +    platforms = platforms.linux; # MacOS is supported but I have no device to test
> +  };

overuses of `with lib;`:
- #208242

```suggestion
  meta = {
    description = "Keyviz is a free and open-source tool to visualize your keystrokes ⌨️  and 🖱️ mouse actions in real-time";
    homepage = "https://github.com/mulaRahul/keyviz";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ Cyberczy ];
    mainProgram = "keyviz";
    platforms = lib.platforms.linux; # MacOS is supported but I have no device to test
  };
```
