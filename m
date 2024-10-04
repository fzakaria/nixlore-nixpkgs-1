From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 11.1.2 -> 11.2
Date: Fri, 04 Oct 2024 07:56:36 +0000
Message-ID: <344917.rc1787316962@nixpkgs.nixlore.dev>
In-Reply-To: <344917.patch.05071d58a87c@nixpkgs.nixlore.dev>
References: <344917@nixpkgs.nixlore.dev> <344917.patch.05071d58a87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344917#discussion_r1787316962
X-GitHub-Login: pbsds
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

please use a reproducible url

```suggestion
      # https://github.com/bootleg/ret-sync/pull/126
      name = "something.patch";
      url = "https://github.com/bootleg/ret-sync/commit/d81d953c24b4369b499e90ba64c1c9f78513a008.patch";
```
