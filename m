From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen-ng: 3.8.0 -> 4.0.0
Date: Sat, 24 Feb 2024 23:02:55 +0000
Message-ID: <289285.rc1501711295@nixpkgs.nixlore.dev>
In-Reply-To: <289285.patch.5bb5352541c8@nixpkgs.nixlore.dev>
References: <289285@nixpkgs.nixlore.dev> <289285.patch.5bb5352541c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289285#discussion_r1501711295
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
> @@ -1,52 +1,46 @@
> [...]
> +  version = "4.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "vkohaupt";
>      repo = "vokoscreenNG";
>      rev = version;
> -    sha256 = "sha256-4tQ/fLaAbjfc3mt2qJsW9scku/CGUs74SehDaZgLPj4=";
> +    sha256 = "sha256-Y6+R18Gf3ShqhsmZ4Okx02fSOOyilS6iKU5FW9wpxvY=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
