From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Sat, 25 Oct 2025 18:12:55 +0000
Message-ID: <412668.rc2462977699@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2462977699
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,188 @@
> [...]
> +in
> +{
> +  options.services.librechat = {
> +    enable = lib.mkEnableOption "the LibreChat server";
> +    package = lib.mkPackageOption pkgs "librechat" { };
> +    openFirewall = lib.mkEnableOption null // {
> +      description = "Whether to open the port in the firewall.";
> +    };

I think this is somewhat ugly and it requires knowing the internal implementation of `mkEnableOption`, and I don't see similar usage in nixpkgs.

For `openFirewall` in other modules there are some uses of `mkEnableOption`, but the majority uses `mkOption`, even though it's more verbose, I think we should stick to that.

cc @pluiedev (https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2120830912)


```suggestion
    openFirewall = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Whether to open the port in the firewall.
      '';
    };
```
