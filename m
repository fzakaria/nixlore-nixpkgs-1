From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igsc: init at 0.9.6
Date: Wed, 16 Apr 2025 16:27:32 +0000
Message-ID: <399062.rc2047304644@nixpkgs.nixlore.dev>
In-Reply-To: <399062.patch.e30106c7f831@nixpkgs.nixlore.dev>
References: <399062@nixpkgs.nixlore.dev> <399062.patch.e30106c7f831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399062#discussion_r2047304644
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metee/package.nix b/pkgs/by-name/me/metee/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "metee";
> +  version = "5.0.0";
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "metee";
> +    tag = version;

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "metee";
  version = "5.0.0";
  
  src = fetchFromGitHub {
    owner = "intel";
    repo = "metee";
    tag = finalAttrs.version;
```
