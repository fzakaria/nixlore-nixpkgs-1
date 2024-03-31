From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sun, 31 Mar 2024 16:31:19 +0000
Message-ID: <294641.c2028815576@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2028815576
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I have it working is during [this commit](https://github.com/tymscar/dotfiles/tree/6e606286bf43c156b65a55075af6ef3e71629818).
[Here](https://github.com/tymscar/dotfiles/blob/6e606286bf43c156b65a55075af6ef3e71629818/apps/i3wm/default.nix#L83) is where I start sunshine, from my i3 config.
[Here](https://github.com/tymscar/dotfiles/blob/6e606286bf43c156b65a55075af6ef3e71629818/devices/bender/home.nix#L5-L9) is where I define it for cuda support. (it works without this too, unlike the service in this pr, but it just does not have nvenc support)


I'm not sure how I could run that without root but with cap-sys-admin because I cant change the files in the nix store.

But its very important to note that using the service you wrote, without capsysadmin, gives me errors like `Error: Failed to gain CAP_SYS_ADMIN` that go away if I set it to true.

So that isnt the root of the issue here. The GPU not being detecting doesent seem to be influenced at all by it.
