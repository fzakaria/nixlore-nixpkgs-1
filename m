From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Sun, 04 May 2025 04:16:28 +0000
Message-ID: <384691.rc2072515792@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc1990311548@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc1990311548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2072515792
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -121,7 +121,6 @@ let
>          "-D bundled-gsl=OFF"
>          # "-D bundled-renamenoise=OFF" # not packaged in nixpkgs yet
>          "-D update=OFF"
> -        "-D overlay-xcompile=OFF"

This commit should be squashed with the follow-up, [mumble: add overlay=False build option as we have our own target for the overlay](https://github.com/NixOS/nixpkgs/pull/384691/commits/90f24d2657f3cba17004a7fce3348c239cb05052), since this commit alone breaks building mumble.

However, by disabling Overlay support its related menu disappears from the Mumble settings window, and I assume that provides easy use of it. So this might be a breaking change. Unless we figure out how we can bring it back with the mumble_overlay package, I'm rather negative about disabling it.

What's your reason for disabling overlay? Is it needed for MacOS that it compiles or just for cleaning up the build options? In case of MacOS, we could disable it specifically for that platform.
