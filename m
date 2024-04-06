From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sat, 06 Apr 2024 10:09:22 +0000
Message-ID: <300402.rc1554560986@nixpkgs.nixlore.dev>
In-Reply-To: <300402.patch.e683c1658d06@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.patch.e683c1658d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1554560986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
> @@ -148,29 +155,69 @@ in
> [...]
> +      ++ lib.optional isV50 SDL2
> +      ++ lib.optional (!isV50) SDL
> +      ++ lib.optionals enableStoneSense [ allegro5 libGLU libGL ];
> +
> +    preConfigure = lib.optionalString isV50 ''
> +      # Trick the build system into not downloading any files.
> +      if [ -f CMake/DownloadFile.cmake ]; then
> +        cat <<-EOF > CMake/DownloadFile.cmake

Should we maybe do a patch instead to make this easier to manage?
