From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2l: init at 1.3.0
Date: Thu, 09 Nov 2023 13:59:35 +0000
Message-ID: <266457.rc1388043302@nixpkgs.nixlore.dev>
In-Reply-To: <266457.patch.66d8916ae87d@nixpkgs.nixlore.dev>
References: <266457@nixpkgs.nixlore.dev> <266457.patch.66d8916ae87d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266457#discussion_r1388043302
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oauth2l/package.nix b/pkgs/by-name/oa/oauth2l/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  # Fix tests by preventing them from writing to /homeless-shelter.
> +  preCheck = "export HOME=$(mktemp -d)";
> +
> +  meta = with lib; {
> +    description = "Oauth2l (\"oauth tool\") is a simple CLI for interacting with Google API authentication";

Try not to repeat the name of the package in the description
