From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnvBubblewrap: set meta.mainProgram
Date: Mon, 25 Nov 2024 15:45:18 +0000
Message-ID: <358550.rc1856845601@nixpkgs.nixlore.dev>
In-Reply-To: <358550.patch.e6199124df8e@nixpkgs.nixlore.dev>
References: <358550@nixpkgs.nixlore.dev> <358550.patch.e6199124df8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358550#discussion_r1856845601
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -333,6 +333,10 @@ runCommandLocal name
>              '';
>          inherit args fhsenv;
>        };
> +
> +      meta = {
> +        mainProgram = executableName;
> +      } // meta;

This means that the underlying meta.mainProgram will override this mainProgram. Is that what you meant?
