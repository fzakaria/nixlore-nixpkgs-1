From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 11.1.2 -> 11.2
Date: Fri, 04 Oct 2024 12:03:53 +0000
Message-ID: <344917.rc1787613878@nixpkgs.nixlore.dev>
In-Reply-To: <344917.rc1787316962@nixpkgs.nixlore.dev>
References: <344917@nixpkgs.nixlore.dev> <344917.rc1787316962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344917#discussion_r1787613878
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ret-sync/default.nix b/pkgs/tools/security/ghidra/extensions/ret-sync/default.nix
> @@ -14,7 +15,14 @@ buildGhidraExtension {
> [...]
>      hash = "sha256-+G5ccdHnFL0sHpueuIYwLRU9FhzN658CYqQCHCBwxV4=";
>    };
> -
> +  patches = [
> +    # This patch is needed to get the extension compiling with Ghidra 11.2.
> +    # Once it's fixed upstream, the src can be updated and this can be removed.
> +    (fetchpatch {
> +      url = "https://github.com/bootleg/ret-sync/pull/126.patch";

Thanks, fixed.
