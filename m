From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python311Packages.openstacksdk: 3.3.0 -> 4.0.0
Date: Sun, 01 Sep 2024 19:20:00 +0000
Message-ID: <338474.rc1740180748@nixpkgs.nixlore.dev>
In-Reply-To: <338474.patch.8b4fa8c7abd2@nixpkgs.nixlore.dev>
References: <338474@nixpkgs.nixlore.dev> <338474.patch.8b4fa8c7abd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338474#discussion_r1740180748
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bindep/default.nix b/pkgs/development/python-modules/bindep/default.nix
> @@ -1,42 +1,49 @@
> [...]
> +  pythonImportsCheck = [ "bindep" ];
>  
>    meta = with lib; {
>      description = "Bindep is a tool for checking the presence of binary packages needed to use an application / library";
>      homepage = "https://docs.opendev.org/opendev/bindep/latest/";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ melkor333 ];
> +    maintainers = teams.openstack.members ++ (with maintainers; [ melkor333 ]);

Could you remove me as maintainer? I only packaged it as a dependency for another tool I needed (IIRC for `ansible-builder/ansible-navigator`). Therefore I'm completely unfamiliar with the tool. :)
