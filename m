From: "henkkuli" <henkkuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/factorio: better support for Factorio mods
Date: Sat, 15 Mar 2025 21:08:32 +0000
Message-ID: <388285.rc1997328075@nixpkgs.nixlore.dev>
In-Reply-To: <388285.rc1994831612@nixpkgs.nixlore.dev>
References: <388285@nixpkgs.nixlore.dev> <388285.rc1994831612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388285#discussion_r1997328075
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio/utils.nix b/pkgs/by-name/fa/factorio/utils.nix
> @@ -83,4 +84,45 @@ in
> [...]
> +        let
> +          # It is up to the user to tell curl how to authenticate against mods.factorio.com.
> +          # The easiest way is to prefetch the file.
> +          src = fetchurl {
> +            name = file_name;
> +            url = "https://mods.factorio.com${download_url}";
> +            inherit sha1;
> +          };

I agree that you don't want to include the secrets in nix store. There exists .netrc that Nix somewhat supports, but I don't think Factorio's API supports basic auth. So even that is out of the question and we should just use `requireFile` here.
