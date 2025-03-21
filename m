From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 3.2.0 -> 5.2.0
Date: Fri, 21 Mar 2025 11:42:24 +0000
Message-ID: <385730.rc2007407190@nixpkgs.nixlore.dev>
In-Reply-To: <385730.patch.e1b8acf7ca9c@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev> <385730.patch.e1b8acf7ca9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730#discussion_r2007407190
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
> @@ -34,6 +34,18 @@ let
> [...]
> +  # Nixpkgs moved to xeus 5.2.0, but we need 3.2.0
> +  xeus_3_2_0 = xeus.overrideAttrs (oldAttrs: {
> +    version = "3.2.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "jupyter-xeus";
> +      repo = "xeus";
> +      version = "3.2.0";

```suggestion
      tag = "3.2.0";
```
