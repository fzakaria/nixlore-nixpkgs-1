From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Wed, 25 Oct 2023 14:50:01 +0000
Message-ID: <263242.rc1371901875@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1371091629@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1371091629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1371901875
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  preFixup = ''
> +     gappsWrapperArgs+=(
> +    --prefix PYTHONPATH : "$PYTHONPATH"
> +    --prefix LD_LIBRARY_PATH : "${libsoup_3.out}/lib"
> +    --prefix PATH : "${lib.makeBinPath [yt-dlp]}"
> +     )

This is the only thing left, fixing rn
