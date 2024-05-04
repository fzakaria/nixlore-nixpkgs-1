From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/shells-environment: #276818 follow up
Date: Sat, 04 May 2024 13:05:10 +0000
Message-ID: <308779.c2094160140@nixpkgs.nixlore.dev>
In-Reply-To: <308779@nixpkgs.nixlore.dev>
References: <308779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308779#issuecomment-2094160140
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparison for reviewing (output of grep is sorted the same as in configuration.nix for readability).

```bash
$ cat configuration.nix
{
  boot.isContainer = true;

  environment.variables = {
    _TEST_VAR_FLOAT = 3.14;
    _TEST_VAR_LONG_FLOAT = 3.141592653589793;
    _TEST_VAR_NUM = 3;
    _TEST_VAR_PATH = /etc/nixos;
    _TEST_VAR_STRING = "Drive stand election lose other";

    _TEST_VAR_LIST_FLOAT = [ 3.14 6.91 ];
    _TEST_VAR_LIST_LONG_FLOAT = [ 3.141592653589793 6.912020665538062 ];
    _TEST_VAR_LIST_NUM = [ 91231 5234 ];
    _TEST_VAR_LIST_PATH = [ /etc/nixos /etc/nixos/abc ];
    _TEST_VAR_LIST_STRING = [ "Drive stand election lose other" "You same generation parent continue six reflect food" ];
  };

  system.stateVersion = "24.05";
}
$ gh pr checkout 308779
$ nix build -I nixos-config=configuration.nix -I nixpkgs=. -f ./nixos config.system.build.toplevel
$ grep _TEST result/etc/set-environment
export _TEST_NUM="3"
export _TEST_PATH="/etc/nixos"
export _TEST_STRING="Drive stand election lose other"
export _TEST_LIST_NUM="91231:5234"
export _TEST_VAR_LIST_PATH="/nix/store/9a7q6cc4f9d8sx6ib92v04xj3h2rh870-nixos:/nix/store/78wv9ad687h7713fl7ssm6040c9frq4z-abc"
export _TEST_LIST_STRING="Drive stand election lose other:You same generation parent continue six reflect food"
$ git checkout upstream/nixos-unstable
HEAD is now at 63c3a29ca824 Merge pull request #308440 from K900/skip-hibernate-test
$ nix build -I nixos-config=configuration.nix -I nixpkgs=. -f ./nixos config.system.build.toplevel
$ grep _TEST result/etc/set-environment
export _TEST_FLOAT="3.140000"
export _TEST_LONG_FLOAT="3.141593"
export _TEST_NUM="3"
export _TEST_PATH="/etc/nixos"
export _TEST_STRING="Drive stand election lose other"
export _TEST_LIST_FLOAT="3.140000:6.910000"
export _TEST_LIST_LONG_FLOAT="3.141593:6.912021"
export _TEST_LIST_NUM="91231:5234"
export _TEST_LIST_STRING="Drive stand election lose other:You same generation parent continue six reflect food"
$ git checkout 89cd26c # commit before #276818
$ grep _TEST result/etc/set-environment
export _TEST_PATH="/nix/store/9a7q6cc4f9d8sx6ib92v04xj3h2rh870-nixos"
export _TEST_STRING="Drive stand election lose other"
```

To clarify, if some variable is omitted in grep result, it raises an error.
