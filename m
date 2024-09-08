From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkPythonEditablePackage: init
Date: Sun, 08 Sep 2024 06:26:27 +0000
Message-ID: <339228.c2336565424@nixpkgs.nixlore.dev>
In-Reply-To: <339228@nixpkgs.nixlore.dev>
References: <339228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339228#issuecomment-2336565424
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could conjure up an implementation of a hook-based editable builder, but it's usage would have to look like:
``` nix
buildPythonPackage {
  pname = "my-editable";
  version = "0.1.0";

  # Assuming that you'd want to use pyproject.toml from current directory, don't know if there is a more elegant way to express this
  # If you'd forget to filter your sources the point of the editable is kinda moot since you'd rebuild all the time anyway.
  src = lib.filesets.toSource {
    root = ./.;
    fileset = [ ./pyproject.toml ];
  };

  pyproject = true;

  editableRoot = "$REPO_ROOT";

  nativeBuildInputs = [
    editablePatchHook # Patches pyproject.toml with the editable root build and forces hatchling to be the build-system
  ];
}
```

That's a lot of stuff to get right every time for every user. I prefer a function abstraction based approach in this instance, even though I generally agree that we should move towards hooks.
