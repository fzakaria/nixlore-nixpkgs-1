From: "Builditluc" <Builditluc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 34
Date: Thu, 08 Aug 2024 02:39:24 +0000
Message-ID: <332505.rc1708464668@nixpkgs.nixlore.dev>
In-Reply-To: <332505.rc1708295156@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev> <332505.rc1708295156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505#discussion_r1708464668
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-TQcxzfiqKeCQZUKLHnPjBa/0WsYJhER3fmr4cRGFknw=";
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/codecrafters-io/cli/internal/utils.Version=${version}"
> +    "-X github.com/codecrafters-io/cli/internal/utils.Commit=${commit}"

This doesn't seem to work (I can't get `nix-build` to show me the exact value used, but I think the `$(cat ./COMMIT)` doesn't get evaluated

The logs:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/py819mcmhkzbc2828qmfm1jmp9cvhbw7-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage ./cmd/codecrafters
# github.com/codecrafters-io/cli/cmd/codecrafters
usage: link [options] main.o
  -B note
        add an ELF NT_GNU_BUILD_ID note when using ELF
  -E entry
        set entry symbol name
  -H type
        set header type
...
```
