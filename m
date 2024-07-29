From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 29 Jul 2024 16:26:09 +0000
Message-ID: <313497.c2256379709@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2256379709
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I finally decided to use `resholve.mkDerivation`.

`substitute`'s params are a little bit ugly as they can't be gathered into a string, and look even worse after formatting, and it cannot resolve dependencies, so it will make the script a bit stiff to write.

`writeShellApplication` looks good at first, as we can simply replace `@...@` with `lib.replaceStrings` after `lib.readFile`, but we cannot easily add the manpage together with it, unless we add another layer of `symlinkJoin`, which seems a bit dull. So I wanted to add a `extraInstallCommands` like appimage builder does, but then I thought there's a reason behind calling it "write". It's not for more complex derivations.

`resholve.mkDerivation` is kinda good, as it automatically completes executables to absolute paths and throws errors when dependencies are missing, which is nice to avoid impurity. It's just that we need to call `shellcheck` explicitly, but this can be written as a hook in the future, so there is nothing to complain about.

More opinions are welcomed!
