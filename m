From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Sun, 19 Jan 2025 23:51:25 +0000
Message-ID: <373107.rc1921662005@nixpkgs.nixlore.dev>
In-Reply-To: <373107@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1921662005
X-GitHub-Login: corngood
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

This is pretty cumbersome?  Can we somehow make this easier on the package maintainer without losing important flexibility?
