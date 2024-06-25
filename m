From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keymapp: Migrate to pkg/by-name, nixfmt-rfc-style and update 1.1.1 -> 1.2.1
Date: Tue, 25 Jun 2024 20:15:37 +0000
Message-ID: <320606.rc1653506143@nixpkgs.nixlore.dev>
In-Reply-To: <320606.rc1653490266@nixpkgs.nixlore.dev>
References: <320606@nixpkgs.nixlore.dev> <320606.rc1653490266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320606#discussion_r1653506143
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9495,8 +9495,6 @@ with pkgs;
>  
>    keyfuzz = callPackage ../tools/inputmethods/keyfuzz { };
>  
> -  keymapp = callPackage ../applications/misc/keymapp { };
> -

`pkgs/by-name` are not exposed in that File anylonger unless one needs overrides or other special cases
So I removed it from the file when migrating to `pkgs/by-name`
See https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#name-based-package-directories for further ref.

I mean we could keep it for having a stable override API for eG. Webkitgtk and set the correct versions there, but I honestly don't see much benefit here in the context
