From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: 2.6.1 -> 3.0.0
Date: Sat, 04 Jan 2025 09:26:14 +0000
Message-ID: <370596.rc1902920167@nixpkgs.nixlore.dev>
In-Reply-To: <370596.patch.f7d6e4ae1386@nixpkgs.nixlore.dev>
References: <370596@nixpkgs.nixlore.dev> <370596.patch.f7d6e4ae1386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370596#discussion_r1902920167
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
> @@ -24,13 +25,16 @@ buildGoModule rec {
> [...]
>      [
>        "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
>      ];
>  
> -  vendorHash = "sha256-aDLeYi4nsMKxtE59au6I3mSEY0/6Vo0ujWFbLca+0wQ=";
> +  vendorHash = "sha256-GUPBrSgwxVXA3vEVbY36IZQfd2jEhvgk0OlFdP/2DU0=";
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  vendorHash = "sha256-GUPBrSgwxVXA3vEVbY36IZQfd2jEhvgk0OlFdP/2DU0=";

  __darwinAllowLocalNetworking = true;

  passthru.updateScript = nix-update-script { };
```
Maybe this will fix the failing tests on darwin.
