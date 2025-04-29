From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumphfdl: init at 1.6.1
Date: Tue, 29 Apr 2025 00:38:31 +0000
Message-ID: <402475.rc2065148687@nixpkgs.nixlore.dev>
In-Reply-To: <402475.patch.ff0120edcbc9@nixpkgs.nixlore.dev>
References: <402475@nixpkgs.nixlore.dev> <402475.patch.ff0120edcbc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402475#discussion_r2065148687
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dumphfdl/package.nix b/pkgs/by-name/du/dumphfdl/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "dumphfdl";
> +  version = "1.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "szpajder";
> +    repo = "dumphfdl";
> +    tag = "v${version}";

using finalAttrs would be preferred in this case
```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "dumphfdl";
  version = "1.6.1";

  src = fetchFromGitHub {
    owner = "szpajder";
    repo = "dumphfdl";
    tag = "v${finalAttrs.version}";
```
