From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libansilove: init at 1.4.2
Date: Sat, 17 May 2025 21:57:00 +0000
Message-ID: <408159.rc2094218287@nixpkgs.nixlore.dev>
In-Reply-To: <408159.patch.79927b4ec250@nixpkgs.nixlore.dev>
References: <408159@nixpkgs.nixlore.dev> <408159.patch.79927b4ec250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408159#discussion_r2094218287
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libansilove/package.nix b/pkgs/by-name/li/libansilove/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = {
> +    description = "Library for converting ANSI, ASCII, and other formats to PNG";
> +    homepage = "https://github.com/ansilove/libansilove";
> +    changelog = "https://github.com/ansilove/libansilove/blob/${src.rev}/ChangeLog";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ jethair ];
> +    mainProgram = "libansilove";
> +    platforms = lib.platforms.all;

I'm not quite sure about it being for *all* platforms per se. Upstream appears to only support Linux, macOS and the three BSDs - maybe `lib.platforms.unix` would fit better?
