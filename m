From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.switchboard-plug-about: Backport AppStream 1.0 build fix
Date: Mon, 04 Dec 2023 20:40:08 +0000
Message-ID: <272049.rc1414467414@nixpkgs.nixlore.dev>
In-Reply-To: <272049.patch.ff98aa0ef0a8@nixpkgs.nixlore.dev>
References: <272049@nixpkgs.nixlore.dev> <272049.patch.ff98aa0ef0a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272049#discussion_r1414467414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
> @@ -29,6 +30,15 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # Add support for AppStream 1.0
> +    # https://github.com/elementary/switchboard-plug-about/pull/275
> +    (fetchpatch {
> +      url = "https://github.com/elementary/switchboard-plug-about/commit/72d7da13da2824812908276751fd3024db2dd0f8.patch";
> +      sha256 = "sha256-R7oW3mL77/JNqxuMiqxtdMlHWMJgGRQBBzVeRiqx8PY=";

```suggestion
      hash = "sha256-R7oW3mL77/JNqxuMiqxtdMlHWMJgGRQBBzVeRiqx8PY=";
```
