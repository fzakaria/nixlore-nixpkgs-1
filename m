From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igsc: init at 0.9.6
Date: Wed, 16 Apr 2025 16:25:56 +0000
Message-ID: <399062.rc2047299295@nixpkgs.nixlore.dev>
In-Reply-To: <399062.patch.567702bb43bd@nixpkgs.nixlore.dev>
References: <399062@nixpkgs.nixlore.dev> <399062.patch.567702bb43bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399062#discussion_r2047299295
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igsc/package.nix b/pkgs/by-name/ig/igsc/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "igsc";
> +  version = "0.9.5";
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "igsc";
> +    tag = "V${version}";

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "igsc";
  version = "0.9.5";
  
  src = fetchFromGitHub {
    owner = "intel";
    repo = "igsc";
    tag = "V${finalAttrs.version}";
```
