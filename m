From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Thu, 29 May 2025 03:38:14 +0000
Message-ID: <404045.rc2113110788@nixpkgs.nixlore.dev>
In-Reply-To: <404045.rc2105780818@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.rc2105780818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2113110788
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/anki-utils.nix b/pkgs/games/anki/addons/anki-utils.nix
> @@ -0,0 +1,126 @@
> [...]
> +        dontStrip ? true,
> +        nativeBuildInputs ? [ ],
> +        passthru ? { },
> +        meta ? { },
> +        # Script run after "user_files" folder is populated.
> +        # Used when an add-on needs to process and change "user_files" based
> +        # on what the user added to it.
> +        processUserFiles ? "",

I haven't used ankimon, but it looks like it requires runtime state that's stored in `user_files` (where Anki add-ons store anything that needs to persist across updates besides config json). The solution would be to copy its default user files to a mutable location and make the add-on use that location instead of its normal user_files. I'd say add-ons that can't be fully declaratively configured are out of scope here.
`processUserFiles` can accommodate add-ons that need to do process/convert/set up `user_files`, but not ones that need to add more config to it at runtime.
