From: "rrrodzilla" <rrrodzilla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Fri, 06 Sep 2024 17:09:25 +0000
Message-ID: <340011.rc1747459793@nixpkgs.nixlore.dev>
In-Reply-To: <340011.rc1746987089@nixpkgs.nixlore.dev>
References: <340011@nixpkgs.nixlore.dev> <340011.rc1746987089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340011#discussion_r1747459793
X-GitHub-Login: rrrodzilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autogluon/package.nix b/pkgs/by-name/au/autogluon/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    done
> +  '';
> +
> +  # Specify which Python imports to check to verify the installation
> +  pythonImportsCheck = [ "autogluon" ];
> +
> +  # Package metadata
> +  meta = with lib; {

@yunfachi Removing the `with lib;` construct causes an error, as it is necessary to access the maintainers and licenses attributes. Without it, the maintainers and licenses references are undefined. Am I missing something? Otherwise, I'll keep it in place to ensure the package builds correctly.

Thanks again for your guidance!
