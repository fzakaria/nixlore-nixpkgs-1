From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.faster-whisper: 1.1.0 -> 1.1.1
Date: Tue, 11 Feb 2025 14:02:45 +0000
Message-ID: <372406.rc1950912255@nixpkgs.nixlore.dev>
In-Reply-To: <372406.patch.7a15743b54c6@nixpkgs.nixlore.dev>
References: <372406@nixpkgs.nixlore.dev> <372406.patch.7a15743b54c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372406#discussion_r1950912255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15534,11 +15534,13 @@ self: super: with self; {
> [...]
>  
> -  standard-chunk = callPackage ../development/python-modules/standard-chunk { };
> +  standard-chunk = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-chunk { } else null;
>  
> -  standard-telnetlib = callPackage ../development/python-modules/standard-telnetlib { };
> +  standard-imghdr = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-imghdr { } else null;
> +
> +  standard-telnetlib = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-telnetlib { } else null;

Defaulting all those to null is really ugly
