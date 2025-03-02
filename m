From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 09:52:23 +0000
Message-ID: <385636.rc1976586006@nixpkgs.nixlore.dev>
In-Reply-To: <385636.patch.7c12d2cf8931@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev> <385636.patch.7c12d2cf8931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#discussion_r1976586006
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +clangStdenv.mkDerivation (finalAttrs: {
> +  pname = "video2x";
> +  version = "6.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "k4yt3x";
> +    repo = "video2x";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
No need for string extrapolation here.
