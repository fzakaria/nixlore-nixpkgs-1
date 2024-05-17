From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackql: init at 0.5.643
Date: Fri, 17 May 2024 11:33:59 +0000
Message-ID: <312426.rc1604832153@nixpkgs.nixlore.dev>
In-Reply-To: <312426.patch.af9c962bec23@nixpkgs.nixlore.dev>
References: <312426@nixpkgs.nixlore.dev> <312426.patch.af9c962bec23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312426#discussion_r1604832153
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackql/package.nix b/pkgs/by-name/st/stackql/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/stackql/stackql/internal/stackql/cmd.BuildMajorVersion=0"
> +    "-X github.com/stackql/stackql/internal/stackql/cmd.BuildMinorVersion=5"
> +    "-X github.com/stackql/stackql/internal/stackql/cmd.BuildPatchVersion=643"
> +    "-X github.com/stackql/stackql/internal/stackql/cmd.BuildCommitSHA=${src.rev}"
> +    "-X github.com/stackql/stackql/internal/stackql/cmd.BuildShortCommitSHA=${src.rev}"

These will not point to the hash, but instead to your version number

If you want the actual hash, you can use `fetchFromGitHub` with `leaveDotGit = true`, and parse the git log - alternatively, you can specify the hash for the version in `rev` instead.

If these aren't super important, you may also just leave them blank - many packages don't try to keep the git hashes in the builds, even if the underlying program supports it.
