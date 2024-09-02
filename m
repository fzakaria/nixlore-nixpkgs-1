From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: add update script
Date: Mon, 02 Sep 2024 12:42:18 +0000
Message-ID: <327267.rc1740869226@nixpkgs.nixlore.dev>
In-Reply-To: <327267.patch.ef7100c21eba@nixpkgs.nixlore.dev>
References: <327267@nixpkgs.nixlore.dev> <327267.patch.ef7100c21eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327267#discussion_r1740869226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -9,48 +9,20 @@
> [...]
>  , file
> +, writers
>  }:
>  
>  let
>  
> -  version = "5.12.2";
> +  info = builtins.fromJSON (builtins.readFile ./info.json);

We have a handy shorthand for this lib.importJSON
