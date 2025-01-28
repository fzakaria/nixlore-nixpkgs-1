From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbird: disable shell completion generation when cross compiling
Date: Tue, 28 Jan 2025 15:26:34 +0000
Message-ID: <377572.rc1932382105@nixpkgs.nixlore.dev>
In-Reply-To: <377572.patch.1ac714032b68@nixpkgs.nixlore.dev>
References: <377572@nixpkgs.nixlore.dev> <377572.patch.1ac714032b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377572#discussion_r1932382105
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -91,7 +91,7 @@ buildGoModule rec {
>          ''
>            mv $out/bin/${lib.last (lib.splitString "/" module)} $out/bin/${binary}
>          ''
> -        + lib.optionalString (!ui) ''
> +        + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform && !ui) ''

```suggestion
        + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform && !ui) ''
```
