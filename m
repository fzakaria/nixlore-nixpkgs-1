From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imap-tools: 1.10.0 -> 1.11.0
Date: Wed, 13 Aug 2025 07:17:50 +0000
Message-ID: <422413.rc2272305606@nixpkgs.nixlore.dev>
In-Reply-To: <422413.patch.a3e2680ff374@nixpkgs.nixlore.dev>
References: <422413@nixpkgs.nixlore.dev> <422413.patch.a3e2680ff374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422413#discussion_r2272305606
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -40,6 +40,17 @@ let
> [...]
>  
> +      # TODO remove when paperless-ngx is updated past 2.17.1
> +      imap-tools = prev.imap-tools.overridePythonAttrs {
> +        version = "1.10.0";
> +        src = fetchFromGitHub {
> +          owner = "ikvk";
> +          repo = "imap_tools";
> +          tag = "v${version}";

I think this tag is wrong and only works because the hash is already cached (?).

I think `version` refers to the `let` binding "2.17.1" here instead of the "1.10.0". I think it would be better to hardcode the version twice here than shadowing the let binding with a `rec` - it won't need to be updated anyway.

```suggestion
          tag = "v1.10.0";
```
