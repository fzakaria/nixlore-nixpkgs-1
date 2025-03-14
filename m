From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redpanda-connect: init at 4.47.1
Date: Fri, 14 Mar 2025 21:56:32 +0000
Message-ID: <381463.rc1996335538@nixpkgs.nixlore.dev>
In-Reply-To: <381463.patch.603dac0c3668@nixpkgs.nixlore.dev>
References: <381463@nixpkgs.nixlore.dev> <381463.patch.603dac0c3668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381463#discussion_r1996335538
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redpanda-connect/package.nix b/pkgs/by-name/re/redpanda-connect/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Fancy stream processing made operationally mundane";
> +    mainProgram = "redpanda-connect";
> +    homepage = "https://www.redpanda.com/connect";
> +    changelog = "https://github.com/redpanda-data/connect/blob/v${version}/CHANGELOG.md";
> +    license = lib.licenses.asl20;

```suggestion
    # quoting https://github.com/redpanda-data/connect/blob/main/licenses/README.md
    # Apache-2.0 covers the majority of connectors and functionality.
    # RCL (Redpanda Community License) covers enterprise features.
    license = lib.licenses.asl20; # sub-package "cmd/redpanda-connect-community" is Apache-2.0-licensed
```
So the license is correct if "cmd/redpanda-connect-community" fits in the first category.
