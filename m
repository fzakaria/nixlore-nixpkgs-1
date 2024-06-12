From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Wed, 12 Jun 2024 16:03:58 +0000
Message-ID: <315205.rc1636743913@nixpkgs.nixlore.dev>
In-Reply-To: <315205.patch.aefaf8f50bfb@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev> <315205.patch.aefaf8f50bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#discussion_r1636743913
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
> @@ -33,6 +36,9 @@ stdenv.mkDerivation rec {
>      capstone
>      freetype
>      glfw
> +  ] ++ lib.optionals withWayland [
> +    libxkbcommon
> +    wayland

This should only affect Linux builds:

```suggestion
  ] ++ lib.optionals (stdenv.isLinux && withWayland) [
    libxkbcommon
    wayland
```
