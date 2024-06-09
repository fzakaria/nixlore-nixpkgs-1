From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_nexusmods-app_0.4.1_=E2=86=92_0.5.2?=
Date: Sun, 09 Jun 2024 22:38:27 +0000
Message-ID: <317852.c2156820852@nixpkgs.nixlore.dev>
In-Reply-To: <317852@nixpkgs.nixlore.dev>
References: <317852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317852#issuecomment-2156820852
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blocked by what seems like [this issue](https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2156782626):

```console
❯ nix-shell maintainers/scripts/update.nix --argstr package nexusmods-app

this derivation will be built:
  /nix/store/jq9mmjkarxdylc3w1rskhmfgm1adl9z3-packages.json.drv
building '/nix/store/jq9mmjkarxdylc3w1rskhmfgm1adl9z3-packages.json.drv'...

Going to be running update for following packages:
 - nexusmods-app-0.4.1

Press Enter key to continue...
Running update for:
 - nexusmods-app-0.4.1: UPDATING ...
 - nexusmods-app-0.4.1: ERROR

--- SHOWING ERROR LOG FOR nexusmods-app-0.4.1 ----------------------

cp: cannot stat '/tmp/deps-nexusmods-app-e6jxVa/home/.nuget/packages/*': No such file or directory


--- SHOWING ERROR LOG FOR nexusmods-app-0.4.1 ----------------------
The update script for nexusmods-app-0.4.1 failed with exit code 1
```

Update: Fixed by [temporarily overriding the release name](https://github.com/nazarewk-iac/nix-configs/commit/5a76297893bbb171c440da90fb5e417bf9993bfe#diff-9bd1903895edc8ec69ce6debf7823905ba99fa41c35d4482d0464ab7f47aa627).
