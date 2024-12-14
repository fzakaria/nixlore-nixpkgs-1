From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limbo: init at 0.0.9
Date: Sat, 14 Dec 2024 12:20:12 +0000
Message-ID: <364720.rc1885052612@nixpkgs.nixlore.dev>
In-Reply-To: <364720.patch.695aa047956f@nixpkgs.nixlore.dev>
References: <364720@nixpkgs.nixlore.dev> <364720.patch.695aa047956f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364720#discussion_r1885052612
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limbo/package.nix b/pkgs/by-name/li/limbo/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Interactive SQL shell for Limbo";
> +    homepage = "https://github.com/tursodatabase/limbo";
> +    changelog = "https://github.com/tursodatabase/limbo/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/tursodatabase/limbo/releases/tag/${src.tag}";
```
This would be even better I guess.
