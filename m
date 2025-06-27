From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] local-content-share: init at 31
Date: Fri, 27 Jun 2025 22:57:02 +0000
Message-ID: <420524.rc2172959556@nixpkgs.nixlore.dev>
In-Reply-To: <420524.patch.e0e3180f6b8f@nixpkgs.nixlore.dev>
References: <420524@nixpkgs.nixlore.dev> <420524.patch.e0e3180f6b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420524#discussion_r2172959556
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-content-share/package.nix b/pkgs/by-name/lo/local-content-share/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```

The `finalAttrs` pattern is usually preferred in places of rec because it allows for [overriding](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes).
