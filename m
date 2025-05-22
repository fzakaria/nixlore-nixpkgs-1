From: "madeddie" <madeddie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhue-cli: init at 0.18
Date: Thu, 22 May 2025 19:06:07 +0000
Message-ID: <402853.rc2103231030@nixpkgs.nixlore.dev>
In-Reply-To: <402853.rc2101485191@nixpkgs.nixlore.dev>
References: <402853@nixpkgs.nixlore.dev> <402853.rc2101485191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402853#discussion_r2103231030
X-GitHub-Login: madeddie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openhue-cli/package.nix b/pkgs/by-name/op/openhue-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  rev = "f279046f988829b2a38a03f8fd4fb5cebd460dbb";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.rev}"

Apparently the openhue cli needs the HOME env var to be defined, even for running the `version` command. It gives the error `Error: $HOME is not defined`. There is a flag incoming `versionCheckDontIgnoreEnvironment` that would allow injecting a HOME env, but for now, should I implement a manual `installCheckPhase`?

(also see: #407553 )
