From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] zarf: 0.41.0 -> 0.50.0
Date: Sat, 22 Mar 2025 22:30:52 +0000
Message-ID: <388272.rc2008959361@nixpkgs.nixlore.dev>
In-Reply-To: <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev> <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272#discussion_r2008959361
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
> @@ -4,40 +4,69 @@
> [...]
> +  checkPhase = ''
> +    go test -failfast $(go list ./... | grep -v '^github.com/zarf-dev/zarf/src/test' | grep -v '^github.com/zarf-dev/zarf/src/internal/packager/images' )
> +  '';
>  
>    ldflags = [
>      "-s"
>      "-w"
>      "-X"

```suggestion
    # to set these properly, see:
    # "Setup release ENV vars" in https://github.com/zarf-dev/zarf/blob/main/.github/workflows/release.yml
    # "ldflags" in https://github.com/zarf-dev/zarf/blob/main/.goreleaser.yaml
    "-X"
```
