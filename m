From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Wed, 02 Jul 2025 22:00:02 +0000
Message-ID: <421740.rc2181048411@nixpkgs.nixlore.dev>
In-Reply-To: <421740.patch.348be18ac4b4@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev> <421740.patch.348be18ac4b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#discussion_r2181048411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
> @@ -69,16 +66,8 @@ stdenv'.mkDerivation (finalAttrs: {
>  
>    buildInputs =
>      lib.optionals pythonSupport [
> -      python
> -    ]
> -    ++ lib.optionals (pythonSupport && python ? isPy2 && python.isPy2) [

Nice. Hopefully, we will be able to drop Python 3 next year too: https://gitlab.gnome.org/GNOME/libxml2/-/issues/891
