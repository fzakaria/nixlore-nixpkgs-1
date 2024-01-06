From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Sat, 06 Jan 2024 16:04:32 +0000
Message-ID: <277642.rc1443792845@nixpkgs.nixlore.dev>
In-Reply-To: <277642.patch.b09de27cd651@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev> <277642.patch.b09de27cd651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#discussion_r1443792845
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -0,0 +1,133 @@
> [...]
> +        ];
> +
> +        nix.settings.trusted-users = [ "@wheel" ];
> +      };
> +    in {
> +      imports = [ ./common/user-account.nix ];
> +
> +      config = targetConfig // {

```suggestion
      config = lib.mkMerge [
        targetConfig
        {
```

A bit more robust, for when changes are needed later.
