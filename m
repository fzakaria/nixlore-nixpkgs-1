From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vagrant
Date: Fri, 29 Nov 2024 17:01:01 +0000
Message-ID: <348938.c2508159894@nixpkgs.nixlore.dev>
In-Reply-To: <348938@nixpkgs.nixlore.dev>
References: <348938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348938#issuecomment-2508159894
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanneskastl because there is no option for vagrant you should be able to put the package into `home.packages`:
~~~nix
home.packages = [
  (vagrant.override {withLibvirt=false;})
];
~~~

Otherwise you could check the FAQ: https://nix-community.github.io/home-manager/index.xhtml#_how_do_i_change_the_package_used_by_a_module
