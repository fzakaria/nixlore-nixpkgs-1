From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Thu, 01 Aug 2024 19:04:20 +0000
Message-ID: <322593.rc1700688323@nixpkgs.nixlore.dev>
In-Reply-To: <322593.patch.21d76a4ff3b0@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.patch.21d76a4ff3b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1700688323
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
> @@ -73,6 +75,8 @@ buildPythonPackage rec {
>          python-heatclient
>          python-ironicclient
>          python-manilaclient
> +        python-neutronclient
> +        python-octaviaclient

```suggestion
```

Sorry I said a mistake, it cannot work with python-octaviaclient currently.
Because we have an infinite recursion here when building openstackclient-full which depends on python-octaviaclient which depends on openstackclient, which depends on python-octaviaclient...

openstackclient-full does not build currently.
