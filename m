From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] encfs,grass,mayavi,aggdraw,vorbis-tools: fix builds on staging-next
Date: Fri, 10 Nov 2023 14:59:36 +0000
Message-ID: <266681.rc1389508883@nixpkgs.nixlore.dev>
In-Reply-To: <266681.rc1389505587@nixpkgs.nixlore.dev>
References: <266681@nixpkgs.nixlore.dev> <266681.rc1389505587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266681#discussion_r1389508883
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
> @@ -26,6 +27,24 @@ buildPythonPackage rec {
>      hash = "sha256-n0J+8spska542S02ibpr7KJMhGDicG2KHJuEKJrT/Z4=";
>    };
>  
> +  patches = [

Probably due to the lack of Python 3.11 compatibility, but the incompatible function pointer conversion error would be specific to staging-next due to the clang 16 upgrade.

Should I split the commit or separate it out and target master?
