From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-designateclient: init at 6.0.1
Date: Fri, 26 Jul 2024 20:42:40 +0000
Message-ID: <328506.rc1693588935@nixpkgs.nixlore.dev>
In-Reply-To: <328506@nixpkgs.nixlore.dev>
References: <328506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328506#discussion_r1693588935
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23394,6 +23394,7 @@ with pkgs;
>  
>    openstackclient = with python311Packages; toPythonApplication python-openstackclient;
>    barbicanclient = with python311Packages; toPythonApplication python-barbicanclient;
> +  designateclient = with python311Packages; toPythonApplication python-designateclient;

A console_scripts entrypoint is missing in setup.cfg for designateclient
See https://github.com/openstack/python-designateclient/blob/master/setup.cfg#L30

So no executable is present in bin/designate.
That's why I didn't had designateclient in all-packages here.
