From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: use llvm-readtapi instead of tapi
Date: Sat, 11 Jan 2025 00:48:54 +0000
Message-ID: <372801.rc1911779595@nixpkgs.nixlore.dev>
In-Reply-To: <372801.patch.e30ba30304db@nixpkgs.nixlore.dev>
References: <372801@nixpkgs.nixlore.dev> <372801.patch.e30ba30304db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372801#discussion_r1911779595
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
> @@ -10,36 +10,32 @@ in
> [...]
>              .
>            end
>            | .main_library.reexported_libraries[].names[] |= select([.] | inside($libs) | not)
> -        ' usr/lib/$libSystem > usr/lib/$libSystem~
> -        mv usr/lib/$libSystem~ usr/lib/$libSystem
> +        ' > usr/lib/$libSystem~
> +        # Convert libSystem back to tbd-v4 because not all tooling supports the JSON-based format yet.
> +        llvm-readtapi -delete-input --filetype=tbd-v4 usr/lib/$libSystem~ -o usr/lib/$libSystem

Is the single `-` in `-delete-input` right here?
