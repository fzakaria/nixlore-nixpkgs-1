From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatbox: 1.11.3 -> 1.11.12
Date: Fri, 18 Apr 2025 05:01:14 +0000
Message-ID: <399638.rc2050035087@nixpkgs.nixlore.dev>
In-Reply-To: <399638.patch.0ab032520115@nixpkgs.nixlore.dev>
References: <399638@nixpkgs.nixlore.dev> <399638.patch.0ab032520115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399638#discussion_r2050035087
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatbox/package.nix b/pkgs/by-name/ch/chatbox/package.nix
> @@ -2,35 +2,40 @@
> [...]
> +    hash = "sha256-sfR4fXpREPdEoPoez5ugCpn/ubpB6EhkvpVq6rz0BSg=";
>    };
>  
> -  appimageContents = appimageTools.extract { inherit pname version src; };
> -in
> -appimageTools.wrapType2 {
> -  inherit pname version src;
> +  src = appimageTools.extract {

Having both `source` and `src` as names is a bit confusing, and does not meet [the convention in Manual](https://nixos.org/manual/nixpkgs/stable/#ssec-pkgs-appimageTools-extracting)
