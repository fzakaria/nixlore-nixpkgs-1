From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] espanso: 2.1.8 -> 2.2-unstable-2024-05-14
Date: Sat, 18 May 2024 20:22:13 +0000
Message-ID: <311724.rc1605892111@nixpkgs.nixlore.dev>
In-Reply-To: <311724.rc1605693861@nixpkgs.nixlore.dev>
References: <311724@nixpkgs.nixlore.dev> <311724.rc1605693861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311724#discussion_r1605892111
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -108,47 +106,47 @@ rustPlatform.buildRustPackage rec {
> [...]
>    meta = with lib; {
>      description = "Cross-platform Text Expander written in Rust";
>      mainProgram = "espanso";
>      homepage = "https://espanso.org";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ kimat pyrox0 ];
> +    maintainers = with maintainers; [ kimat pyrox0 n8henrie ];
>      platforms = platforms.unix;

I'm also seeing the error trying to compile sys-locale for x86_64-darwin.

I found [this issue](https://github.com/NixOS/nixpkgs/issues/214872) with a similar error fixed in [this PR](https://github.com/NixOS/nixpkgs/pull/215782) by @wegank . Unfortunately a similar change here (dropping `Foundation`, using `callPackage` from the 11.0 SDK, and explicitly inheriting frameworks from the 11.0 SDK) also fails.

Here's another open issue with a similar error: https://github.com/NixOS/nixpkgs/issues/210558 -- again @wegank comes to the rescue (with the suggestion to take dependencies from the 11.0 SDK).
