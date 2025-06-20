From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Fri, 20 Jun 2025 11:56:41 +0000
Message-ID: <417959.rc2158789491@nixpkgs.nixlore.dev>
In-Reply-To: <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev> <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#discussion_r2158789491
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-cli/package.nix b/pkgs/by-name/fo/foxglove-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  preVersionCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +
> +  meta = {
> +    changelog = "https://github.com/foxglove/foxglove-cli/releases/tag/v${finalAttrs.version}";
> +    description = "Foxglove CLI to interact with the Foxglove platform";

Starting with the project name might conflict with https://github.com/NixOS/nixpkgs/blob/5543a5444ccc6fdfd3ff10da946c45861dfd4a44/pkgs/README.md?plain=1#L431-L432

The suggested alternative seems sufficient. Feel free to rephrase if you prefer.

```suggestion
    description = "Interact with the Foxglove platform";
```
