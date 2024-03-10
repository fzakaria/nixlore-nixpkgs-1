From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap{,-splitter}: make deterministic add missing phase hook calls
Date: Sun, 10 Mar 2024 16:17:21 +0000
Message-ID: <294708.rc1518889943@nixpkgs.nixlore.dev>
In-Reply-To: <294708.rc1518888899@nixpkgs.nixlore.dev>
References: <294708@nixpkgs.nixlore.dev> <294708.rc1518888899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294708#discussion_r1518889943
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/splitter/default.nix b/pkgs/applications/misc/mkgmap/splitter/default.nix
> @@ -74,7 +95,7 @@ stdenv.mkDerivation rec {
>      downloadPage = "https://www.mkgmap.org.uk/download/splitter.html";
>      sourceProvenance = with sourceTypes; [
>        fromSource
> -      binaryBytecode  # deps
> +      binaryBytecode # deps
>      ];
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ sikmir ];

I added `mainProgram` and reordered the attributes asciibetically. If you don't want that, I can revert.
