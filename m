From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkpointBuildTools.prepareCheckpointBuild: stop at `installPhase`
Date: Wed, 13 Mar 2024 12:50:55 +0000
Message-ID: <295594.rc1523195963@nixpkgs.nixlore.dev>
In-Reply-To: <295594.r1934085788@nixpkgs.nixlore.dev>
References: <295594@nixpkgs.nixlore.dev> <295594.r1934085788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295594#discussion_r1523195963
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/checkpointBuild/default.nix b/pkgs/test/checkpointBuild/default.nix
> @@ -1,12 +1,24 @@
> [...]
> +  })).overrideAttrs (previousAttrs: {
> +    doInstallCheck = true;
> +    postInstallCheck = previousAttrs.postInstallCheck or "" + ''
> +      [[ -e "''${!outputBin}/bin/hello" ]]
> +    '';
> +  });
> +  baseHelloArtifacts = checkpointBuildTools.prepareCheckpointBuild hello-with-installcheck;
> +  patchedHello = hello-with-installcheck.overrideAttrs (old: {

Another derivation that actually has a following phase after the install phase might be a better target for the test.
At least, we add an explicit test here.
