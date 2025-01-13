From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Mon, 13 Jan 2025 14:54:23 +0000
Message-ID: <367496.c2587323931@nixpkgs.nixlore.dev>
In-Reply-To: <367496@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#issuecomment-2587323931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't work on systems that use `doas` instead of `sudo`.

Then don't use doas or the sudo shim, they are none standard anyway and break basic things as you noted and the project is abandonware anyway since 3 to 4 year depending on how you count https://github.com/Duncaen/OpenDoas

> Add a simple runtime warning in paperless-manage that asks users to manually run the command with doas.

It needs to be a hard error as the linked issue demonstrates and if we turn it into an hard error then we might as well just sudo to the correct user to not get in our way.

> Enable sudo in the paperless module. Unsafe and intrusive, not viable.

Not necessary as it is enabled by default but we can easily exit the script if people are not using sudo and the script is run as the wrong user.

> we sudo/doas-exec the whole paperless-manage script to run the env setup after sudo/doas.

That could be a solution but since EnvironmentFile from systemd allows us to have the secret file 400 for root:root we would be loosing that.

> Note: Module btrbk has a [similar sudo/doas check](https://github.com/nixos/nixpkgs/blob/master/nixos/modules/services/backup/btrbk.nix?rgh-link-date=2024-12-27T11%3A54%3A54Z#L97). It probably doesn't make sense yet to extract this to a common lib function.

I am not doing that since I am aware of the pitfalls it has with the shared nginx module and to my knowledge it cannot easily be done correct on a module level.
