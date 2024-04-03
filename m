From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sudo: update command options enum for newer sudo version
Date: Wed, 03 Apr 2024 16:52:17 +0000
Message-ID: <300993.rc1550109585@nixpkgs.nixlore.dev>
In-Reply-To: <300993.rc1549968226@nixpkgs.nixlore.dev>
References: <300993@nixpkgs.nixlore.dev> <300993.rc1549968226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300993#discussion_r1550109585
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -163,9 +163,9 @@ in
>                  };
>  
>                  options = mkOption {
> -                  type = with types; listOf (enum [ "NOPASSWD" "PASSWD" "NOEXEC" "EXEC" "SETENV" "NOSETENV" "LOG_INPUT" "NOLOG_INPUT" "LOG_OUTPUT" "NOLOG_OUTPUT" ]);
> +                  type = with types; listOf (enum [ "NOPASSWD" "PASSWD" "NOEXEC" "EXEC" "SETENV" "NOSETENV" "LOG_INPUT" "NOLOG_INPUT" "LOG_OUTPUT" "NOLOG_OUTPUT" "MAIL" "NOMAIL" "FOLLOW" "NOFLLOW" "INTERCEPT" "NOINTERCEPT"]);
>                    description = mdDoc ''
> -                    Options for running the command. Refer to the [sudo manual](https://www.sudo.ws/man/1.7.10/sudoers.man.html).
> +                    Options for running the command. Refer to the [sudo manual](https://www.sudo.ws/docs/man/1.9.15/sudoers.man/).

yup thats a good change! I was originally looking at the grammar [here](https://www.sudo.ws/docs/man/1.9.15/sudoers.man/#User_specification), but thats a better link you have
