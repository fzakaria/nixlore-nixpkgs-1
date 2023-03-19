From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Store derivation src data in a json file
Date: Sun, 19 Mar 2023 16:45:39 +0000
Message-ID: <295033.c1988793117@nixpkgs.nixlore.dev>
In-Reply-To: <295033@nixpkgs.nixlore.dev>
References: <295033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295033#issuecomment-1988793117
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you expand on why it was more annoying to do manual updates to JSON files vs nix files?

Because I would need to update version and hash in a JSON file, and then do other changes in another file. Also it was not possible to see what version the package is with just a glance at the Nix expression.

> I don't think that the convention of storing the source data in a src.json file is fragile.

It is fragile in the sense that the file name is not enforced so we would still need to parse the Nix file to find the file name. Well, I guess we could add `assert (builtins.baseNameOf path) == "src.json"` to `stdenv.srcFromJSON`.
