From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcomix: 2.2.1 -> 3.0.0
Date: Mon, 08 Jan 2024 13:15:38 +0000
Message-ID: <279598.rc1444618997@nixpkgs.nixlore.dev>
In-Reply-To: <279598.patch.42a3cb8ea4b1@nixpkgs.nixlore.dev>
References: <279598@nixpkgs.nixlore.dev> <279598.patch.42a3cb8ea4b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279598#discussion_r1444618997
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcomix/package.nix b/pkgs/by-name/mc/mcomix/package.nix
> @@ -8,37 +8,53 @@
> [...]
> +  # Prevent double wrapping
>    dontWrapGApps = true;
>  
>    preFixup = ''
>      makeWrapperArgs+=(
>        "''${gappsWrapperArgs[@]}"
> -      "--prefix" "PATH" ":" "${lib.makeBinPath ([ p7zip lhasa mupdf ] ++ lib.optional (unrarSupport) unrar)}"
> +      "--prefix" "PATH" ":" "${lib.makeBinPath ([ p7zip ] ++ lib.optional unrarSupport unrar)}"

was those removed?
