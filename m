From: "ashish0kumar" <ashish0kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mufetch: init at 0.1.1
Date: Tue, 01 Jul 2025 10:21:42 +0000
Message-ID: <421425.rc2177135226@nixpkgs.nixlore.dev>
In-Reply-To: <421425.rc2177076106@nixpkgs.nixlore.dev>
References: <421425@nixpkgs.nixlore.dev> <421425.rc2177076106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421425#discussion_r2177135226
X-GitHub-Login: ashish0kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mufetch/package.nix b/pkgs/by-name/mu/mufetch/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-aXSNM6z/U+2t0aGtr5MIjTb7huAQY/yRf6Oc1udLJYI=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/ashish0kumar/mufetch/cmd.version=${finalAttrs.version}"

Hey! I'm running into an issue with the `versionCheckHook`. The problem is that it always tries to create its config directory (even for simple `--version` calls), but `$HOME` isn't available during the Nix build.

I've tried a few different things:
- Setting `HOME = "/tmp"` in the derivation
- Using `preInstallCheck` to export a temp HOME
- Adding `writableTmpDirAsHomeHook`

But I keep getting "Failed to initialize config: $HOME is not defined" when the version check runs.

The version `ldflags` are actually working fine, when I test manually with HOME set, it shows version 0.1.1 correctly. It's just the automated check that's having trouble.

What do you think would be the best approach here? Should I skip the version check since this tool needs config setup anyway, or is there a better way to handle the HOME issue that I'm missing?
