From: "francoisrob" <francoisrob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Thu, 08 May 2025 13:01:46 +0000
Message-ID: <289936.c2862971708@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2862971708
X-GitHub-Login: francoisrob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get my devshells working again:
I added a flutter nixpkgs input that points to the commit of the nixpkgs I used that used to work(in my projects):
```nix
inputs = {
...
    flutter-nixpkgs = {
      url = "github:NixOS/nixpkgs/10069ef4cf863633f57238f179a0297de84bd8d3";
    };
...
}
```

I then changed the nixpkgs that the devshells are using to use the flutter nixpkgs instead:
```nix
  outputs = {
    nixpkgs
    ...
  } @ inputs: let
    system = "x86_64-linux";

    # pkgs = import nixpkgs {
    #   inherit system;
    #   inherit overlays;
    # };

    devshells = import ./devshells {
      inherit inputs;
      # inherit pkgs;
      pkgs = import inputs.flutter-nixpkgs {
        system = system;
      };
    };
  in {
    devShells.${system} = devshells;
    ...
```

```bash
  flutter --version
Flutter 3.27.4 • channel stable • https://github.com/flutter/flutter.git
Framework • revision nixpkgs000 () • 1970-01-01 00:00:00
Engine • revision 82bd5b7209
Tools • Dart 3.6.2 • DevTools 2.40.3
```
