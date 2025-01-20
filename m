From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Mon, 20 Jan 2025 00:41:26 +0000
Message-ID: <373107.rc1921674666@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1921662005@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1921662005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1921674666
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
> @@ -56,19 +59,43 @@ buildDotnetModule rec {
> [...]
> +
> +  autoPatchcilIgnoreMissingDeps = [
> +    # libc is loaded in a different way, but it works without patchcil
> +    "c"
> +    "libc"
> +
> +    # Windows libraries
> +    "gdi32"

There's not much we can do without building a list of dependencies that only work on a given platform.
I feel like that's too much work honestly, and nothing prevents someone from naming a library the same as a windows-native counterpart on Unix.
