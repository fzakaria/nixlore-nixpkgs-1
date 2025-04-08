From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gftp: modernize
Date: Tue, 08 Apr 2025 01:40:58 +0000
Message-ID: <396891.rc2032245555@nixpkgs.nixlore.dev>
In-Reply-To: <396891.patch.0b2d1c35b187@nixpkgs.nixlore.dev>
References: <396891@nixpkgs.nixlore.dev> <396891.patch.0b2d1c35b187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396891#discussion_r2032245555
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gftp/package.nix b/pkgs/by-name/gf/gftp/package.nix
> @@ -35,24 +36,29 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace lib/gftp.h --replace-fail "size_t remote_addr_len" "socklen_t remote_addr_len"
> +  '';
> +
>    preConfigure = ''
>      ./autogen.sh
>    '';
>  
>    hardeningDisable = [ "format" ];

```suggestion

  doInstallCheck = true;
  nativeInstallCheck = [ versionCheckHook ];

```
