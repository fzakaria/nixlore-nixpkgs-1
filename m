From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] inter-nerdfont: init at 4.0
Date: Thu, 11 Jul 2024 15:23:55 +0000
Message-ID: <326331.rc1674219018@nixpkgs.nixlore.dev>
In-Reply-To: <326331.patch.45d14085614f@nixpkgs.nixlore.dev>
References: <326331@nixpkgs.nixlore.dev> <326331.patch.45d14085614f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326331#discussion_r1674219018
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inter-nerdfont/package.nix b/pkgs/by-name/in/inter-nerdfont/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +let
> +  version = "4.0";
> +in stdenvNoCC.mkDerivation {
> +  pname = "inter-nerdfont";
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://github.com/rsms/inter/releases/download/v${version}/Inter-${version}.zip";

Use `finalAttrs` to allow versison overrides
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "inter-nerdfont";
  version = "4.0";

  src = fetchzip {
    url = "https://github.com/rsms/inter/releases/download/v${finalAttrs.version}/Inter-${finalAttrs.version}.zip";
```

(with extra parenthesis at the end)
