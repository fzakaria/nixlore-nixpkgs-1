From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Tue, 16 Jul 2024 18:36:01 +0000
Message-ID: <326430.rc1679886928@nixpkgs.nixlore.dev>
In-Reply-To: <326430.patch.323012ced251@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.patch.323012ced251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1679886928
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/get-plugins.nix b/pkgs/applications/editors/vim/plugins/get-plugins.nix
> @@ -1,19 +1,28 @@
> [...]
> +  } { } { };
> +  hasChecksum =
> +    value:
> +    lib.isAttrs value
> +    && lib.hasAttrByPath [
> +      "src"
> +      "outputHash"
> +    ] value;

As a nixpkgs-fmt user this feels ugly.
I wonder if this would be ok? I think it's cleaner to use the built-in syntax anyway.

```suggestion
    && (value?src.outputHash);
```
