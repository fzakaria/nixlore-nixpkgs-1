From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 23 Sep 2024 06:46:12 +0000
Message-ID: <339197.rc1770840500@nixpkgs.nixlore.dev>
In-Reply-To: <339197.patch.8d15ee11acca@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.patch.8d15ee11acca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1770840500
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextflow.nix b/nixos/tests/nextflow.nix
> @@ -0,0 +1,62 @@
> [...]
> +    testScript =
> +      { nodes, ... }:
> +      ''
> +        start_all()
> +        machine.wait_for_unit("docker.service")
> +        machine.succeed("docker load < ${bash}")
> +        machine.succeed("run-nextflow-pipeline >&2")
> +        #machine.succeed("nextflow run -ansi-log false ${hello} >&2")

I'm pretty sure you aware of that due to the draft state, but I'm just noting that it'd be nice to take a decision here.
