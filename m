From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcs: 4.8.0 -> 5.20.4, adopt, refactor
Date: Sun, 07 Jan 2024 10:48:55 +0000
Message-ID: <279271.rc1443981618@nixpkgs.nixlore.dev>
In-Reply-To: <279271.patch.6eed92e64995@nixpkgs.nixlore.dev>
References: <279271@nixpkgs.nixlore.dev> <279271.patch.6eed92e64995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279271#discussion_r1443981618
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/richardwilkes/gcs/releases/tag/${src.rev}";
> +    description = "A stand-alone, interactive, character sheet editor for the GURPS 4th Edition roleplaying game system";
> +    homepage = "https://gurpscharactersheet.com/";
> +    license = lib.licenses.mpl20;
> +    mainProgram = "gcs";
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

unless there are cgo specific limitations, this can be removed and use default set by buildGoModule
