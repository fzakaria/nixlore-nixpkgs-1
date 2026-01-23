From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Fri, 23 Jan 2026 18:06:09 +0000
Message-ID: <303209.rc2722291772@nixpkgs.nixlore.dev>
In-Reply-To: <303209.rc2721976824@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.rc2721976824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r2722291772
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +  nativeBuildInputs = [
> +    (with rustPlatform; [
> +      cargoSetupHook
> +      bindgenHook
> +    ])
> +    cargo
> +    protobuf
> +    libclang

Thanks @SuperSandro2000, I should have had `strictDeps = true;` from the start! It helped me tighten up the deps:
- `rustPlatform.bindgenHook` provides `libclang` to `buildInputs`
- `swi-prologWithDeps` needs to be in both
- `gnum4` was unused entirely (was needed for an earlier version, I think)
- `pkg-config` wasn't needed to build the main package (just for the Prolog part)
