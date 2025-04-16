From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-pam: remove BerkeleyDB dependency
Date: Wed, 16 Apr 2025 12:24:18 +0000
Message-ID: <397693.rc2046813042@nixpkgs.nixlore.dev>
In-Reply-To: <397693.patch.9a6a8cb35521@nixpkgs.nixlore.dev>
References: <397693@nixpkgs.nixlore.dev> <397693.patch.9a6a8cb35521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397693#discussion_r2046813042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
> @@ -83,6 +83,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/linux-pam/linux-pam";
>      description = "Pluggable Authentication Modules, a flexible mechanism for authenticating user";
>      platforms = platforms.linux;
> -    license = licenses.bsd3;
> +    # license = licenses.bsd3; because of gdbm
> +    license = licenses.gpl3Plus;

```suggestion
    license = with licenses; [ bsd3 gpl3Plus ];
```
at most it is this but the upstream license is bsd3 and we don't have a way to reflect a license something through linking.
