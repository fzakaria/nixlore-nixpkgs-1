From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Sun, 11 May 2025 21:10:43 +0000
Message-ID: <406106.rc2083622384@nixpkgs.nixlore.dev>
In-Reply-To: <406106.rc2083512130@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev> <406106.rc2083512130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#discussion_r2083622384
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "wb2osz";
> +      repo = "direwolf";
> +      rev = "486b3cf1f685502af7dc87b0f9c9cead6800d47b";
> +      hash = "sha256-VFBkOWHGZP7GjekHL3GY3BGkVXQbtyD1YPmu0xaQ1ME=";
> +    };
> +
> +    postPatch =

It is actually different; `src/deviceid.c` needs to be patched instead of `src/decode_aprs.c`. I guess I could use `replaceStrings`.
