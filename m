From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticker: 5.0.0 -> 5.0.5
Date: Sun, 01 Jun 2025 12:19:04 +0000
Message-ID: <412718.rc2119074703@nixpkgs.nixlore.dev>
In-Reply-To: <412718.patch.ec1361ca1208@nixpkgs.nixlore.dev>
References: <412718@nixpkgs.nixlore.dev> <412718.patch.ec1361ca1208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412718#discussion_r2119074703
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/ticker/package.nix b/pkgs/by-name/ti/ticker/package.nix
> @@ -22,7 +22,7 @@ buildGoModule rec {
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X github.com/achannarasappa/ticker/v4/cmd.Version=${version}"
> +    "-X github.com/achannarasappa/ticker/v${builtins.head (lib.splitString "." version)}/cmd.Version=${version}"

```suggestion
    "-X github.com/achannarasappa/ticker/v${lib.versions.major version}/cmd.Version=${version}"
```
