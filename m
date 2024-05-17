From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Code-Editor Zed
Date: Fri, 17 May 2024 16:32:50 +0000
Message-ID: <284064.c2117965580@nixpkgs.nixlore.dev>
In-Reply-To: <284064@nixpkgs.nixlore.dev>
References: <284064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284064#issuecomment-2117965580
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update to earlier, putting a rust-analyzer symlink in `~/.config/zed/languages/rust-analyzer` still makes their upgrade checks run, crap out, and remove or ignore your file.
> 
> Instead, you have to put this in `~/.config/zed/settings.json`:
> 
> ```json
>   "lsp": {
>     "rust-analyzer": {
>       "binary": {
> 	"path": "/nix/store/vlq2srikjqhkv57jx6pa198g8zxr9ajr-rust-analyzer-2024-04-29/bin/rust-analyzer",
>       },
>     },
>   },
> ```
> 
> I haven't yet figured out a way to do that without hardcoding the path there -- hot mess, I need to update the config every now and then, especially if one needs different rust-analyzer versions for different projects. I'm assuming it'll need code changes. https://github.com/zed-industries/zed/blob/f550f23b97bcb0d900d7c321af7d91d52d97160e/crates/languages/src/rust.rs#L36 is the code path that undocumented config triggers.

You can also link to rust-analyzer like this: `"path": "/etc/profiles/per-user/patka/bin/rust-analyzer"`
So you don't have to update the store path everytime you do an update.
