From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: add shell completions and fix version output
Date: Mon, 04 Mar 2024 23:33:35 +0000
Message-ID: <288146.rc1511931486@nixpkgs.nixlore.dev>
In-Reply-To: <288146.patch.ef0ed7684185@nixpkgs.nixlore.dev>
References: <288146@nixpkgs.nixlore.dev> <288146.patch.ef0ed7684185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288146#discussion_r1511931486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/regclient/default.nix b/pkgs/development/tools/regclient/default.nix
> @@ -20,22 +28,50 @@ buildGoModule rec {
> [...]
> +        lndir -silent $bin $out
> +
> +        unset bin outputBin
> +      '')
> +      bins
> +  );
> +
> +  passthru.tests = lib.attrsets.mergeAttrsList (

```suggestion
  passthru.tests = lib.mergeAttrsList (
```
