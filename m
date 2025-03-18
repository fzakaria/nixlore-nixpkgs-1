From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Tue, 18 Mar 2025 15:54:19 +0000
Message-ID: <390996.rc2001386473@nixpkgs.nixlore.dev>
In-Reply-To: <390996.patch.cc3d409adca4@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev> <390996.patch.cc3d409adca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#discussion_r2001386473
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
> @@ -177,6 +188,8 @@ def __init__(self) -> None:
>      def maybe_prefix(self, message: str, attributes: dict[str, str]) -> str:
>          if "machine" in attributes:
>              return f"{attributes['machine']}: {message}"
> +        if "prefix" in attributes:
> +            return f"{attributes['prefix']}{message}"

I think this was from a previous iteration and isn't needed anymore.
