From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: move to by-name, add curl impersonation support
Date: Sun, 21 Jul 2024 23:32:15 +0000
Message-ID: <329015.rc1685833372@nixpkgs.nixlore.dev>
In-Reply-To: <329015.patch.9f13d0bce28f@nixpkgs.nixlore.dev>
References: <329015@nixpkgs.nixlore.dev> <329015.patch.9f13d0bce28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329015#discussion_r1685833372
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -1,46 +1,37 @@
> [...]
>    # The websites yt-dlp deals with are a very moving target. That means that
>    # downloads break constantly. Because of that, updates should always be backported
>    # to the latest stable release.
>    version = "2024.7.16";
>    pyproject = true;
>  
> -  src = fetchPypi {
> +  src = python3Packages.fetchPypi {

Afaicr we use top-level fetcher:

```suggestion
  src = fetchPypi {
```
