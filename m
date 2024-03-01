From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cemu: 2.0-65 -> 2.0-66, pin imgui 1.90.1
Date: Fri, 01 Mar 2024 10:48:40 +0000
Message-ID: <289867.rc1508819904@nixpkgs.nixlore.dev>
In-Reply-To: <289867.patch.3ab1bb141464@nixpkgs.nixlore.dev>
References: <289867@nixpkgs.nixlore.dev> <289867.patch.3ab1bb141464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289867#discussion_r1508819904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cemu/default.nix b/pkgs/applications/emulators/cemu/default.nix
> @@ -32,7 +32,19 @@
> [...]
> +let
> +  #cemu 2.0-65 doesn't build with imgui 1.90.2 or newer
> +  imgui' = imgui.overrideAttrs {
> +    version = "1.90.1";
> +    src = fetchFromGitHub {
> +      owner = "ocornut";
> +      repo = "imgui";
> +      rev = "v1.90.1";

```suggestion
  imgui' = imgui.overrideAttrs rec {
    version = "1.90.1";
    src = fetchFromGitHub {
      owner = "ocornut";
      repo = "imgui";
      rev = "v${version}";
```
