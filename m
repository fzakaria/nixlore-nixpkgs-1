From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fish: add functions setting
Date: Thu, 27 Feb 2025 22:03:52 +0000
Message-ID: <377595.r2649166799@nixpkgs.nixlore.dev>
In-Reply-To: <377595@nixpkgs.nixlore.dev>
References: <377595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377595#pullrequestreview-2649166799
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would suggest simplifying this and giving more emphasis to the Fish code. We don't need to translate every aspect of the fish function call syntax to Nix, we just need to put it in the right place.
May I suggest the following?
```nix
{
  programs.fish.functions = [
    ''
      function name
        echo "hello world"
      end
    ''
    ''
      function name2
        echo "hello world 2"
      end
    ''
  ];
}
```
will write:
```console
$ ls /etc/fish/functions
name.fish
name2.fish
```
The module will only get the function name from the string (maybe a few assertions to ensure every item in that list is actually a function call), and write the whole thing to a file. No need for specifying anything in an attr, thus reducing the size of the module and reducing our maintenance workload if Fish adds new features to the function syntax.
