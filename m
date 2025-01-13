From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add aarch64-linux
Date: Mon, 13 Jan 2025 22:29:37 +0000
Message-ID: <373536.rc1913884805@nixpkgs.nixlore.dev>
In-Reply-To: <373536.patch.934768bf103f@nixpkgs.nixlore.dev>
References: <373536@nixpkgs.nixlore.dev> <373536.patch.934768bf103f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373536#discussion_r1913884805
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -7,23 +7,37 @@
>    writeScript,
>  }:
>  let
> +  inherit (stdenvNoCC.hostPlatform) system;
> +

```suggestion
```
Well, with this implementation, `inherit`ing `system` is not really useful anymore.
