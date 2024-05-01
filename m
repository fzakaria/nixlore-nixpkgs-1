From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turbo: 1.11.3 -> 1.13.2
Date: Wed, 01 May 2024 14:37:04 +0000
Message-ID: <301781.rc1586366431@nixpkgs.nixlore.dev>
In-Reply-To: <301781.patch.a640f69949b5@nixpkgs.nixlore.dev>
References: <301781@nixpkgs.nixlore.dev> <301781.patch.a640f69949b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301781#discussion_r1586366431
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/wrapper.nix b/pkgs/tools/misc/turbo/wrapper.nix
> @@ -0,0 +1,9 @@
> +{ lib, runCommand, makeWrapper, turbo-unwrapped
> +, disableTelemetry ? true, disableUpdateNotifier ? true }:
> +
> +runCommand "turbo" { nativeBuildInputs = [ makeWrapper ]; } ''

I assume `runCommand` supports these inputs.

```suggestion
runCommandNoCC "turbo-${version}" { 
  inherit (turbo-unwrapped) version meta; 
  pname = "turbo";
  nativeBuildInputs = [ makeWrapper ]; 
} ''
```
