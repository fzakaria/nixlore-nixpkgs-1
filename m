From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: allow functional declaration within withPackages
Date: Tue, 31 Oct 2023 06:57:44 +0000
Message-ID: <264292.rc1377126952@nixpkgs.nixlore.dev>
In-Reply-To: <264292.patch.fe4c776ae9c4@nixpkgs.nixlore.dev>
References: <264292@nixpkgs.nixlore.dev> <264292.patch.fe4c776ae9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264292#discussion_r1377126952
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -92,6 +92,7 @@ mapAliases ({
>    bird2 = bird; # Added 2022-02-21
>    bitwig-studio1 = throw "bitwig-studio1 has been removed, you can upgrade to 'bitwig-studio'"; # Added 2023-01-03
>    bitwig-studio2 = throw "bitwig-studio2 has been removed, you can upgrade to 'bitwig-studio'"; # Added 2023-01-03
> +  blender-with-packages = args: lib.warn "blender-with-packages is deprecated and will be removed in later versions" blender.withPackages (_: args.packages) { name = args.name; }; # Added 2023-10-30

Consider advertising the alternative here too: withPackages. Then it's clearer that there's a new method instead of it sounding like it's not supported at all anymore.
