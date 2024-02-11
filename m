From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 11 Feb 2024 04:31:27 +0000
Message-ID: <274052.rc1485461071@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1874301094@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1874301094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1485461071
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,278 @@
> [...]
> +  #region Options
> +  options.services.draupnir = {
> +    enable = mkEnableOption (lib.mdDoc "Draupnir, a moderation tool for Matrix");
> +
> +    accessTokenFile = mkOption {
> +      type = with types; nullOr path;
> +      default = null;
> +      description = lib.mdDoc ''

```suggestion
      description = ''
```
`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557
I wont comment on every instance of it.
