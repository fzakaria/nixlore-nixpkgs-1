From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schismtracker: 20240809 -> 20241226
Date: Sat, 18 Jan 2025 21:35:18 +0000
Message-ID: <374726.rc1921214438@nixpkgs.nixlore.dev>
In-Reply-To: <374726.patch.8e7f27259cc4@nixpkgs.nixlore.dev>
References: <374726@nixpkgs.nixlore.dev> <374726.patch.8e7f27259cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374726#discussion_r1921214438
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/schismtracker/default.nix b/pkgs/applications/audio/schismtracker/default.nix
> @@ -30,9 +33,19 @@ stdenv.mkDerivation rec {
> [...]
> +      (lib.enableFeature true "alsa")
> +      (lib.enableFeature true "alsa-linking")
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      (lib.enableFeature false "sdltest")
> +    ];
>  
>    nativeBuildInputs = [

```suggestion
  strictDeps = true;

  nativeBuildInputs = [
```
