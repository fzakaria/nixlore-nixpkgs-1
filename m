From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcs: 4.8.0 -> 5.20.4, adopt, refactor
Date: Sun, 07 Jan 2024 11:18:03 +0000
Message-ID: <279271.rc1443985657@nixpkgs.nixlore.dev>
In-Reply-To: <279271.rc1443981618@nixpkgs.nixlore.dev>
References: <279271@nixpkgs.nixlore.dev> <279271.rc1443981618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279271#discussion_r1443985657
X-GitHub-Login: TomaSajt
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

https://github.com/richardwilkes/gcs/blob/master/build.sh#L102

Upstream has this limitatation, though I am not sure what are the exact reasons for it

Maybe it was that weird `mupdf` thingy with the `pdf` repo from the same account.
(Haven't checked the other deps, though)

Sadly, I don't have any other platforms than x86_64-linux
