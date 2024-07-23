From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Tue, 23 Jul 2024 19:36:28 +0000
Message-ID: <322593.rc1688616717@nixpkgs.nixlore.dev>
In-Reply-To: <322593.patch.03b19fdb87ea@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.patch.03b19fdb87ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1688616717
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
> @@ -0,0 +1,97 @@
> +{ lib

By the way, do we really need the python-neutronclient package in NixOS (and the dependencies on os-client-config and osprofiler packages)?

Because since the OpenStack Zed release, python-neutronclient has been deprecated and the code has been migrated to [OpenStack Client](https://opendev.org/openstack/python-openstackclient) (it should be in `openstackclient` package in NixOS).

See

* https://lists.openstack.org/archives/list/openstack-discuss@lists.openstack.org/message/KTTBW2DNGELWHKOXMMBAQYTKKQDX2VNF/
* https://docs.openstack.org/python-neutronclient/latest/contributor/transition_to_osc.html
