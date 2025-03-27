From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 17:20:37 +0000
Message-ID: <393448.rc2017218674@nixpkgs.nixlore.dev>
In-Reply-To: <393448.patch.87abb89f9cfb@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.patch.87abb89f9cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2017218674
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  versionCheckHook,
> +}:
> +let
> +  version = "0.3.0";
> +in
> +buildGoModule (finalAttrs: {
> +  pname = "opkssh";
> +  inherit version;

```suggestion
buildGoModule (finalAttrs: {
  pname = "opkssh";
  version = "0.3.0";
```
Yes, but you can/should use `finalAttrs.version` wherever needed (in `ldflags` for instance).
