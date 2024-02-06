From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.12.1 -> 0.13.1
Date: Tue, 06 Feb 2024 00:03:57 +0000
Message-ID: <286287.rc1479071215@nixpkgs.nixlore.dev>
In-Reply-To: <286287.patch.250078ceba19@nixpkgs.nixlore.dev>
References: <286287@nixpkgs.nixlore.dev> <286287.patch.250078ceba19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286287#discussion_r1479071215
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/frigate.nix b/nixos/tests/frigate.nix
> @@ -55,6 +56,6 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
>  
>      machine.succeed("curl http://localhost:5001")

```suggestion
    machine.wait_for_open_port(80)

    machine.succeed("curl --fail http://localhost")
```
