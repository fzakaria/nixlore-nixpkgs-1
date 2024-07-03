From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch from `mkYarnPackage` to `yarn{Config,Build}Hook`.
Date: Wed, 03 Jul 2024 07:35:53 +0000
Message-ID: <324246.c2205301281@nixpkgs.nixlore.dev>
In-Reply-To: <324246@nixpkgs.nixlore.dev>
References: <324246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324246#issuecomment-2205301281
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a form of migration guide to use the new hooks?

I am using some scripted hacks to get the upstream yarn file, which also needs to be converted to the older v1 file to be used in nixpkgs. There are some dirty hacks involved, specific to `pgadmin4`, which would have to be used in the main derivation and not in the seperate `update.sh` script which right now will commit the fixed and ready to use `yarn.lock` file.
(https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/pgadmin/update.sh#L8-L16)

Also `mkYarnModules` did not work for `pgadmin4` which needed special treatment to build the frontend and also uses the `yarn webpacker`. (https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/pgadmin/default.nix#L110-L122)

Is there a way to not use the newly introduced hooks? Is this even desired? Or will I have to find some way to run my specially crafted `update.sh` and `preBuild` yarn magic with the hooks?
