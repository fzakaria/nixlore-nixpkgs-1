From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Sat, 24 Feb 2024 14:06:03 +0000
Message-ID: <283123.rc1501553777@nixpkgs.nixlore.dev>
In-Reply-To: <283123.patch.941ec05a1225@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev> <283123.patch.941ec05a1225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#discussion_r1501553777
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ada-packages.nix b/pkgs/top-level/ada-packages.nix
> @@ -0,0 +1,46 @@
> [...]
> +, generateSplicesForMkScope
> +, gnat
> +}:
> +let
> +  gnat_version = builtins.substring 0 2 "${gnat.version}";
> +in
> +makeScopeWithSplicing' {
> +  otherSplices = generateSplicesForMkScope "gnat" + gnat_version + "Packages";

```suggestion
  otherSplices = generateSplicesForMkScope ("gnat" + gnat_version + "Packages");
```
