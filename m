From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fichub-cli: init at 0.10.3
Date: Wed, 17 Jul 2024 18:03:51 +0000
Message-ID: <325173.rc1681488760@nixpkgs.nixlore.dev>
In-Reply-To: <325173.rc1681401769@nixpkgs.nixlore.dev>
References: <325173@nixpkgs.nixlore.dev> <325173.rc1681401769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325173#discussion_r1681488760
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fichub-cli/package.nix b/pkgs/by-name/fi/fichub-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  # These all attempt to access the network
> +  disabledTests = [
> +    "test_cli_url"
> +    "test_cli_list_url"
> +    "test_cli_infile"
> +  ];

The reason I disabled those tests individually and not the entire file is that there is one test in that file that doesn't try to access the network and thus succeeds (even though all it is doing is checking the version). Did you mean to disable that as well?
