From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: Use the `env` attribute to pass environment variables
Date: Thu, 28 Nov 2024 07:17:37 +0000
Message-ID: <359641.rc1861625288@nixpkgs.nixlore.dev>
In-Reply-To: <359641.patch.3b1ec755ca88@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev> <359641.patch.3b1ec755ca88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641#discussion_r1861625288
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -59,11 +59,13 @@
> [...]
> -
> +  args =
> +    removeAttrs args' (
> +      [ "overrideModAttrs" "vendorSha256" ]
> +      # Compatibility layer to the directly-specified CGO_ENABLED.
> +      # TODO(@ShamrockLee): Remove after Nixpkgs 25.05 branch-off
> +      ++ [ "CGO_ENABLED" ]
> +    );

Nit:

```suggestion
  args = removeAttrs args' [
    "overrideModAttrs"
    "vendorSha256"
    # Compatibility layer to the directly-specified CGO_ENABLED.
    # TODO(@ShamrockLee): Remove after Nixpkgs 25.05 branch-off
    "CGO_ENABLED"
  ];
```
