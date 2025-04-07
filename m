From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gclient2nix: do not depend on nixpkgs path
Date: Mon, 07 Apr 2025 06:39:19 +0000
Message-ID: <396741.rc2030545865@nixpkgs.nixlore.dev>
In-Reply-To: <396741.patch.c6e2cc9b6c02@nixpkgs.nixlore.dev>
References: <396741@nixpkgs.nixlore.dev> <396741.patch.c6e2cc9b6c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396741#discussion_r2030545865
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gclient2nix/package.nix b/pkgs/by-name/gc/gclient2nix/package.nix
> @@ -66,7 +66,7 @@ runCommand "gclient2nix"
>      buildInputs = [ python ];
> 
>      # substitutions
> -    nixpkgs_path = if builtins.pathExists (path + "/.git") then lib.cleanSource path else path;
> +    nixpkgs_path = "<nixpkgs>";

Maybe inline it in the Python script directly then?
