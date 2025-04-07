From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Mon, 07 Apr 2025 08:37:55 +0000
Message-ID: <396754.r2745983498@nixpkgs.nixlore.dev>
In-Reply-To: <396754@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#pullrequestreview-2745983498
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Guelakais ok, good catch, that's not a problem 😄 

You've included a `pythonImportsCheck = [ "colcon_core" ];`, which causes the package to fail should the `colcon_core` module fail to import. If you require more modules to be importable, then you can extend this list. Otherwise that looks fine.

The fact that this is actually a CLI tool however is indeed something we need to handle.
Usually CLI tools end up in `pkgs/by-name`, in your case `pkgs/by-name/co/colcon/package.nix`.
Unlike Python packages, you won't need to register this anywhere like `python-packages.nix`.
You can follow the guide here: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function-topythonapplication-function
It will allow you to reuse the package for the python module. Read it carefully and take your time 😄

Upon completion, `nix-build -A colcon` should build your CLI, `nix-build -A python3Packages.colcon` should build the Python module.

You should make a separate commit for the CLI interface I believe.
`colcon: init at 0.19.0` should be sufficient.
If you have questions, just ping me here, and I'll see what I can do.
