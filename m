From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Tue, 21 May 2024 13:05:48 +0000
Message-ID: <311189.rc1608296105@nixpkgs.nixlore.dev>
In-Reply-To: <311189.patch.e69e59cbced2@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev> <311189.patch.e69e59cbced2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#discussion_r1608296105
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
> @@ -0,0 +1,27 @@
> [...]
> +  ...
> +}:
> +with lib; let
> +  cfg = config.programs.localsend;
> +  firewallPort = 53317;
> +in {
> +  options.programs.localsend = {
> +    enable = mkEnableOption (mdDoc "localsend");

```suggestion
    enable = mkEnableOption "localsend, an open source cross-platform alternative to AirDrop";
```

note that `mdDoc` is removed. You should remove it altogether (description is mdDoc by default now)
