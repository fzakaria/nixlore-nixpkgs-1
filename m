From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimdall: Bring back the other platforms
Date: Sat, 14 Jun 2025 08:03:57 +0000
Message-ID: <407464.rc2146712665@nixpkgs.nixlore.dev>
In-Reply-To: <407464.rc2146319689@nixpkgs.nixlore.dev>
References: <407464@nixpkgs.nixlore.dev> <407464.rc2146319689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407464#discussion_r2146712665
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
> @@ -54,13 +58,15 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    meta = {
> -    broken = enableGUI && !stdenv.hostPlatform.isLinux;

I did test macOS, both build results work fine.

The GUI build on Windows I knew that it wouldn't complete, but given that all the dependencies that do not work are already sufficiently marked as broken / unsupported it seemed like a weird concept to also mark the dependent package as broken (given that there is no indication that it wouldn't work once `qtbase` is fixed up).
