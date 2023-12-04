From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubo: state-related "cannot connect to the api" error
Date: Mon, 04 Dec 2023 14:33:32 +0000
Message-ID: <265048.c1838761217@nixpkgs.nixlore.dev>
In-Reply-To: <265048@nixpkgs.nixlore.dev>
References: <265048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265048#issuecomment-1838761217
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about the first issue, that might be a bug in Kubo itself but I really don't know.
Your second problem (Kubo crashing with `panic: runtime error: index out of range [0] with length 0`) is the same issue as #248447 and should be fixed by #272041.

Some minor comments on your configuration unrelated to the problems you encountered:
- You don't need to set `services.kubo.settings.Mounts.FuseAllowOther` to `true` as that is already the default when `services.kubo.autoMount` is set to `true`. Perhaps I should somehow make this more obvious as figuring this out currently requires reading the NixOS module source code
- If you only access the API with the `ipfs` CLI tools, you shouldn't need to set `services.kubo.settings.Addresses.API` and shouldn't need your `chmod-kubo` hack anymore. Since #226288 the daemon listens on a Unix domain socket by default and if you add your user to the correct group as described in the documentation https://search.nixos.org/options?channel=unstable&show=services.kubo.settings.Addresses.API&query=kubo and log out and back in for the `IPFS_PATH` environment variable to be in your shell, the CLI tools should just work™️
