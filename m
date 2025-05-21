From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: bind ca-bundle to validate url on provisioning
Date: Wed, 21 May 2025 08:03:58 +0000
Message-ID: <409184.rc2099637403@nixpkgs.nixlore.dev>
In-Reply-To: <409184.rc2099468265@nixpkgs.nixlore.dev>
References: <409184@nixpkgs.nixlore.dev> <409184.rc2099468265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409184#discussion_r2099637403
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -881,7 +881,14 @@ in
> [...]
>            // {
> -            BindReadOnlyPaths = mergePaths (defaultServiceConfig.BindReadOnlyPaths ++ secretDirectories);
> +            BindReadOnlyPaths = mergePaths (
> +              defaultServiceConfig.BindReadOnlyPaths
> +              ++ secretDirectories
> +              ++ (lib.optionals (cfg.provision.enable && !cfg.provision.acceptInvalidCerts) [
> +                "/etc/ssl"
> +                "/etc/static/ssl"

I'd agree, but those paths are guarded with opt-in certificate validation. So the paths are required for validation, and If they fail to mount the provisioning script hangs and exits without logging to the journal. So my original argument against fail-closed was that you'll at least get a clear error message.

Thinking about it now; flexibility to define your own ca-bundle for verification and overwriting the path with ENV might be a valid use case, then fail closed should be used.
You're welcome to edit the PR, otherwise I'll update later today.
