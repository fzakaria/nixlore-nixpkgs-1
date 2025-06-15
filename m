From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] valkey: apply patch for CVE-2025-27151
Date: Sun, 15 Jun 2025 12:12:22 +0000
Message-ID: <416794.rc2147752848@nixpkgs.nixlore.dev>
In-Reply-To: <416794.rc2147489604@nixpkgs.nixlore.dev>
References: <416794@nixpkgs.nixlore.dev> <416794.rc2147489604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416794#discussion_r2147752848
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
> @@ -32,7 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-IzerctJUc478dJu2AH20s/A3psiAZWDjQG3USQWqpos=";
>    };
>  
> -  patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
> +  patches = [
> +    (fetchpatch2 {

This bug in fetchpatch2: #257446

The test (for fetchpatch2) is a bit broken and was fixed at least once already: #323824
I'll update the documentation to warn about this issue.
