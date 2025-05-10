From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nnd: init at 0.19
Date: Sat, 10 May 2025 08:02:27 +0000
Message-ID: <405806.rc2083011029@nixpkgs.nixlore.dev>
In-Reply-To: <405806.patch.e3352ec0b8ba@nixpkgs.nixlore.dev>
References: <405806@nixpkgs.nixlore.dev> <405806.patch.e3352ec0b8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405806#discussion_r2083011029
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nn/nnd/package.nix b/pkgs/by-name/nn/nnd/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    description = "A debugger for Linux. Partially inspired by RemedyBG.";
> +    homepage = "https://github.com/al13n321/nnd/tree/main";
> +    license = with lib.licenses; asl20;
> +    maintainers = with lib.maintainers; [ sinjin2300 ];
> +    mainProgram = "nnd";
> +  };
> +}

nit: you could use the `finalAttrs` pattern

other than that, building and running works for me

```suggestion
rust.buildRustPackage (finalAttrs: {
  pname = "nnd";
  version = "0.19";

  src = fetchFromGitHub {
    owner = "al13n321";
    repo = "nnd";
    rev = "v${finalAttrs.version}";
    hash = "sha256-DjJDNsyOrDLaMruGLP3arfrCs/7hW24wfjvPncndY+Q=";
  };

  useFetchCargoVendor = true;
  cargoHash = "sha256-Iwipxy0xKDyFLMmdB2FQve6DULX+46Pi9rOaK0bDTB0=";

  meta = {
    description = "A debugger for Linux. Partially inspired by RemedyBG.";
    homepage = "https://github.com/al13n321/nnd/tree/main";
    license = with lib.licenses; asl20;
    maintainers = with lib.maintainers; [ sinjin2300 ];
    mainProgram = "nnd";
  };
})
```
