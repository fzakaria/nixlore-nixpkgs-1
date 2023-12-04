From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages.mixRelease: deterministic erlang builds
Date: Mon, 04 Dec 2023 00:28:56 +0000
Message-ID: <271288.c1837661319@nixpkgs.nixlore.dev>
In-Reply-To: <271288@nixpkgs.nixlore.dev>
References: <271288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271288#issuecomment-1837661319
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the `livebook` binary from this branch and I ran the NixOS test for the service.  I think everything's fine as far as Livebook goes.

That said, while mentions of erlang have disappeared from the `./result`, it does still appear in the `--query --requisites` output.  I think this is because the `livebook` derivation explicitly uses `wrapProgram` to add `elixir` to the `PATH`, so it's expected, but I'm mentioning it just in case somebody disagrees.
```
$ nix build .#legacyPackages.x86_64-linux.livebook
$ rg "/nix/store/.*/erlang" ./result --files-with-matches --binary
NOTHING
$ nix-store --query --requisites ./result | grep -E 'erlang|elixir'
/nix/store/hadmlq92mvvlwbd3wbh4pxq8n8x637zd-erlang-25.3.2.7
/nix/store/4bqk8f9ai5ycbrxkig187a0h7pixdams-elixir-1.15.7
$ git log -n1
commit 1a510904963d83ebe2615c87b9c3ac43f2469669 (HEAD -> beamPackages-mixRelease-deterministic)
Author: Mathew Polzin <matt.polzin@gmail.com>
Date:   Sun Dec 3 09:53:06 2023 -0600

    beamPackages.mixRelease: Make determinism toggleable
```
