From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warpgate: init at 0.17.0
Date: Fri, 30 May 2025 04:10:04 +0000
Message-ID: <409821.c2921171302@nixpkgs.nixlore.dev>
In-Reply-To: <409821@nixpkgs.nixlore.dev>
References: <409821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409821#issuecomment-2921171302
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Doosty, thanks for reviewing!

> * we should use the nix module system to generate the yaml and have the settings be declarative. I pre-loaded the module with warpgate defaults (generated with `warpgate setup`), it still allows the user to override them and since all the settings are in a module option they can be transparently  `nix eval`ed and also seen on nix indexing websites

Yes I attempted to do so, but I was trying to compile a YAML instead of generating YAML directly over the attribute set, eventually gave up.
Also `database_url` should be considered a secret making it pretty difficult to supply because you need to hardcode the credentials into it if you are not using `sqlite` database. Though I will look into how to do this properly.

> * in my opinion i think some of your options are not needed like stateDir, configFile, bindOnPrivilegedPorts. But maybe someone else can provide some feedback

They can be gone, I couldn't think of a way to determine if we need `CAP_NET_BIND_SERVICE` programmatically but now I do.

> * we can allow providing a file for the initial admin password

I would rather requiring user to run recover-access on first use, than putting a one-use variable into configuration.nix.
