From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnvBubblewrap: set meta.mainProgram
Date: Mon, 25 Nov 2024 15:56:50 +0000
Message-ID: <358550.rc1856864768@nixpkgs.nixlore.dev>
In-Reply-To: <358550.rc1856845601@nixpkgs.nixlore.dev>
References: <358550@nixpkgs.nixlore.dev> <358550.rc1856845601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358550#discussion_r1856864768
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

Seems fine to me.

My question comes about because there's a little dance that these sort of "defaults" often play. They want to make sure that the executable name _for sure_ is a value that's going to work, and so they want the opposite semantics.

```
meta = meta // { mainProgram = executableName; }
```

The use case here, as I understand it, is to make `lib.getExe` work, along with other functions that rely on `meta.mainProgram` being set. Is that right?
