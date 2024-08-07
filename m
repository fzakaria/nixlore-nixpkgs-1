From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwe-client-cli: init at 0.3.2
Date: Wed, 07 Aug 2024 10:29:43 +0000
Message-ID: <332936.rc1706770399@nixpkgs.nixlore.dev>
In-Reply-To: <332936.patch.f242ac49c810@nixpkgs.nixlore.dev>
References: <332936@nixpkgs.nixlore.dev> <332936.patch.f242ac49c810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332936#discussion_r1706770399
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwe-client-cli/package.nix b/pkgs/by-name/cw/cwe-client-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cargoSha256 = "sha256-VyeN3gzvZDIC7wzGhi9t9B9n/rIYLZ8MA6RLcHD/ZyI=";
> +
> +  meta = {
> +    description = "Simple command line client for CWE";
> +    homepage = "https://github.com/NotBalds/cwe-client-cli";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ tbwanderer ];
> +    mainProgram = "cwe-client-cli";

```suggestion
    mainProgram = "cwe-client-cli";
    platforms = lib.platforms.x86_64;
```
Add a list of platforms this can build on, omitting the platforms where this can't be used. From the [.SRCINFO](https://github.com/NotBalds/cwe-client-cli/blob/242bdde883f852c49051fb32af2be8789205901f/.SRCINFO#L5), I gathered this is x86-only, but you can use `lib.platforms.linux` to only build for linux targets of various architectures, or `lib.platforms.unix` to build for all UNIX targets of various architectures, including AArch64 macOS. See [doubles.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix) for a complete list of common lists, or define the platforms manually with a list of string.
