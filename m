From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a `meta.instructions` field
Date: Mon, 13 Nov 2023 21:33:28 +0000
Message-ID: <267284.c1809162442@nixpkgs.nixlore.dev>
In-Reply-To: <267284@nixpkgs.nixlore.dev>
References: <267284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267284#issuecomment-1809162442
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When is a program installed for the first time? The first time a store path for it is realized?

Ahah, that's a good question. So first, it might be a good idea to define different levels of verbosity (some people might want to disable all together these instructions), e.g. based on some environment variables/command flags. Since I’m not aware of all the internals of nix, I might also not be the best one to give the best answer here.

So the first answer might be "whatever is easier to implement". Then, to go into more details, the problem of using the creation of a store path is that it is dependent on garbage collection (or maybe "realized" means something different for you than created? I’m not so sure about the actual terms), and if user A already installed the package, user B might not get the info (ok, this is maybe not so important after all). But if nix provides a way to check the list of "reachable" store paths (like "in the path"), then one might just be able to do a diff of the reachable store paths before and after running the command, and print the appropriate warning messages… One can also only make it work for imperative commands like `nix-shell -p foo` should always print the message of `foo` if it exists and nothing else… I guess this depends a lot on the simplicity of the implementation, efficiency…
