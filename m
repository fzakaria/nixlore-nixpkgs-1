From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openwebrx: 1.2.2 -> 1.2.82, switch to github.com/luarvique fork
Date: Fri, 16 May 2025 19:57:51 +0000
Message-ID: <401555.rc2093607448@nixpkgs.nixlore.dev>
In-Reply-To: <401555.patch.67d074059d57@nixpkgs.nixlore.dev>
References: <401555@nixpkgs.nixlore.dev> <401555.patch.67d074059d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401555#discussion_r2093607448
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
> @@ -82,19 +84,21 @@ let
> [...]
> -    hash = "sha256-i3Znp5Sxs/KtJazHh2v9/2P+3cEocWB5wIpF7E4pK9s=";
> +    owner = "luarvique";
> +    repo = "openwebrx";
> +    rev = "0e13d5f290430d127cf0accd4e3c29e7435ee645";
> +    hash = "sha256-fwU1aMsjMMiq3zffFs8tksnR5bhTdeoeDQTaaLM0p7M=";
>    };
>  
>    propagatedBuildInputs = [

Use `dependencies` instead of `propagatedBuildInputs`? I'm not a Python person.

In #347566 I noticed that this fork supports even more decoders. Could you please add at least `dablin`, `hamlib` and `multimon-ng` here? They're already available in nixpkgs. To verify you can check OpenWebRX' decoder status page.
