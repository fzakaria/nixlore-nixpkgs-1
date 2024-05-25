From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disallow output changes in `installCheckPhase`
Date: Sat, 25 May 2024 16:11:36 +0000
Message-ID: <303361.rc1614758046@nixpkgs.nixlore.dev>
In-Reply-To: <303361.patch.07e3b36883f0@nixpkgs.nixlore.dev>
References: <303361@nixpkgs.nixlore.dev> <303361.patch.07e3b36883f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303361#discussion_r1614758046
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -86,6 +86,25 @@ with pkgs;
> [...]
> +    #     `import` and not `callPackage`, because we manipulate the whole `pkgs`
> +    #     so that we can unit test without rebuilding everything; see setup/default.nix.
> +    basePkgs =
> +      if ! pkgs.config?baseCommit then pkgs
> +      else import ../.. {
> +        inherit (pkgs.stdenv.hostPlatform) system;
> +        config = {
> +          setupScript = "${

```suggestion
          # Set the setup script to the version in the base commit
          # We need setup.sh to be a single file with the same store path as "${./setup.sh}",
          # so that stdenv equals stdenv for the base commit,
          # which turns out to be a bit complicated when it comes from a fetched source.
          setupScript = "${
```
