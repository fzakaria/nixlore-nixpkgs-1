From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhentai: 0.5.3 -> 0.5.25
Date: Tue, 24 Jun 2025 05:27:47 +0000
Message-ID: <419395.rc2162991172@nixpkgs.nixlore.dev>
In-Reply-To: <419395.patch.9a317eb99391@nixpkgs.nixlore.dev>
References: <419395@nixpkgs.nixlore.dev> <419395.patch.9a317eb99391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419395#discussion_r2162991172
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nhentai/package.nix b/pkgs/by-name/nh/nhentai/package.nix
> @@ -1,31 +1,67 @@
> [...]
> +    in
> +    python3.override {
> +      inherit packageOverrides;
> +      self = python;
> +    };
> +
> +in
>  python3Packages.buildPythonApplication rec {

```suggestion
python.pkgs.buildPythonApplication rec {
```
Imho this'd be more consistent + should reduce the closure size
