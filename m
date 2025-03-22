From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Sat, 22 Mar 2025 15:14:15 +0000
Message-ID: <387750.c2745315678@nixpkgs.nixlore.dev>
In-Reply-To: <387750@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#issuecomment-2745315678
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice to see someone got pixelflasher merged! [My PR for pixelflasher](https://github.com/NixOS/nixpkgs/pull/336191/) was left unmerged for months. 

Would you consider adding/accepting a PR for something like the following? The program normally relies on the user to install and supply the path to android-tools manually, which doesn't really fit the Nix philosophy and is frankly is just inconvenient. 

```nix
  # while the application doesn't strictly depend on android-tools at build-time, pixelflasher is
  # completely useless without it
  buildInputs = with python3.pkgs; [
    android-tools
    ...
  ];

   ...

  postPatch = optionalString (builtins.pathExists /run/current-system/sw/bin) ''
    # we set the default android-tools path for convenience
    substituteInPlace config.py --replace-fail \
      "platform_tools_path = None" "platform_tools_path = '/run/current-system/sw/bin/'"
    patchShebangs .
  '';
```

You would be right to point out that my suggested patch defaults to a dynamic path, `/run/current-system/sw/bin/`, which also doesn't fit the Nix philosophy, so you might suggest pointing it to `${android-tools}/bin/`. Unfortunately, as you may have already noticed, since the application saves the android-tools path in a config file after the first run, any future updates to android-tools will require manually updating the android-tools path. Again, very inconvenient.

I also recommend including this as a patch, rather than an upstream fix, since this is a NixOS fix to a NixOS problem.
