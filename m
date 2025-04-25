From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tact: init at 1.6.7
Date: Fri, 25 Apr 2025 19:26:18 +0000
Message-ID: <401419.rc2060778548@nixpkgs.nixlore.dev>
In-Reply-To: <401419.rc2060471450@nixpkgs.nixlore.dev>
References: <401419@nixpkgs.nixlore.dev> <401419.rc2060471450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401419#discussion_r2060778548
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tact/package.nix b/pkgs/by-name/ta/tact/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  yarnBuildScript = "build:fast";
> +
> +  nativeBuildInputs = with pkgs; [
> +    yarnConfigHook
> +    yarnBuildHook
> +    yarnInstallHook
> +    nodejs

that includes the nodejs. Taking pkgs at the top of a package makes it basically impossible to override the inputs.
