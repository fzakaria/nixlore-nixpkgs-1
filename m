From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deutex: init at 5.2.3
Date: Thu, 22 May 2025 03:06:31 +0000
Message-ID: <409483.rc2101531934@nixpkgs.nixlore.dev>
In-Reply-To: <409483.patch.35cfb482381f@nixpkgs.nixlore.dev>
References: <409483@nixpkgs.nixlore.dev> <409483.patch.35cfb482381f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409483#discussion_r2101531934
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "deutex";
> +  version = "5.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Doom-Utils";
> +    repo = "deutex";
> +    tag = "v5.2.3";

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "deutex";
  version = "5.2.3";

  src = fetchFromGitHub {
    owner = "Doom-Utils";
    repo = "deutex";
    tag = "v${finalAttrs.version}";
```
