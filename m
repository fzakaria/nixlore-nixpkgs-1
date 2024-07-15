From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Mon, 15 Jul 2024 05:13:39 +0000
Message-ID: <327063.c2227713399@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2227713399
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, we have prior art with big files with pkgs/development/node-packages/node-packages.nix, which is not really fun to update.

I thought about this for longer and maybe we can set this up in a way that doesn't suck as much. Still it will require some engineering. So if we had a way for users to submit Cargo.lock file to some sort of pastebin prior to submitting the update to nixpkgs and than we had some tooling that could work like this:

```nix
  # stored in a separate file so it's easy to discover with find without having to
  # evaluate nix code
  cargoDeps = fetchFromNixpkgsCargoLocks ./nix-cargo.lock;
```

`./nix-cargo.lock`
```
sha256-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
```

For projects that do have a cargo.lock in their own source tree we woudn't need the pastebin.
But we can specify instead how to get the cargo.lock from the source package.

In the context of the pull request this would use IFD, but when we merge it to nixpkgs, we could use something like a merge-queue that converts IFD to a datatstructure that is in nixpkgs.

```
 all-cargo-locks.nix
 # unclear how to deduplicate version information, but one thing we could do is just
 # storing all versions that we do need per crate in one file.
 crates/li/libc.json
 crates/ni/nix.json
 crates/to/tokio.json
 ...
```

If the file is 100% auto-generated, we should not have issues with merge conflicts as we can just delete the whole thing.

We would also need to modify our CI tooling to allow IFD from this service that provides our cargo.lock
