From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.shimmy: init at 1.3.0, python311Packages.dm-control: init at 1.0.19, python311Packages.noxe-xunitmp: init at 0.4.1
Date: Wed, 08 May 2024 09:30:34 +0000
Message-ID: <309980.rc1593732167@nixpkgs.nixlore.dev>
In-Reply-To: <309980.rc1593245144@nixpkgs.nixlore.dev>
References: <309980@nixpkgs.nixlore.dev> <309980.rc1593245144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309980#discussion_r1593732167
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-control/default.nix b/pkgs/development/python-modules/dm-control/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "google-deepmind";
> +    repo = "dm_control";
> +    rev = "refs/tags/${version}";

I completely agree that I should write `version` instead of `"${version}"`, but in this case it is quite not the same.
A committer told me to do that when I started contributing. It was supposed to prevent branch/tag mismatches.

Do you have more up-to-date infos on this ?
