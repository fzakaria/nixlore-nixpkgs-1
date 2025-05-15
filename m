From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimdall: Bring back the other platforms
Date: Thu, 15 May 2025 21:25:57 +0000
Message-ID: <407464.rc2091982442@nixpkgs.nixlore.dev>
In-Reply-To: <407464.r2845000939@nixpkgs.nixlore.dev>
References: <407464@nixpkgs.nixlore.dev> <407464.r2845000939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407464#discussion_r2091982442
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/heimdall/default.nix b/pkgs/tools/misc/heimdall/default.nix
> @@ -1,46 +1,44 @@
> [...]
>  
> -  preConfigure =
> -    ''
> -      # Give ownership of the Galaxy S USB device to the logged in user.
> -      substituteInPlace heimdall/60-heimdall.rules --replace 'MODE="0666"' 'TAG+="uaccess"'
> -    ''
> -    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -      substituteInPlace libpit/CMakeLists.txt --replace "-std=gnu++11" ""

Removal of this is currently untested, but the old replace pattern does not apply anymore anyway.
