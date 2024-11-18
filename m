From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Mon, 18 Nov 2024 14:18:00 +0000
Message-ID: <356882.rc1846667745@nixpkgs.nixlore.dev>
In-Reply-To: <356882.patch.4b3bacf9bd34@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev> <356882.patch.4b3bacf9bd34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r1846667745
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
> @@ -137,7 +138,7 @@ python.pkgs.buildPythonApplication rec {
>    pythonImportsCheck = [ "calibreweb" ];
>  
>    passthru = {
> -    tests.calibre-web = nixosTests.calibre-web;
> +    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux { inherit (nixosTests) calibre-web; };

I don't think I've ever seen this anywhere else in the tree.

Can you explain why you want to do this?
