From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sun, 12 Jan 2025 22:16:26 +0000
Message-ID: <342138.rc1912549705@nixpkgs.nixlore.dev>
In-Reply-To: <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev> <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138#discussion_r1912549705
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -103,9 +113,66 @@ let
> [...]
> +              ) paths);
> +
> +            resolved_cfg = resolveSecrets "" new_cfg;
> +            secretPaths = collectPaths "" new_cfg;
> +            secretVarsScript = generateSecretVars secretPaths;
> +
> +            jsonString = builtins.toJSON resolved_cfg;
> +            escapedJson = builtins.replaceStrings ["\""] ["\\\""] jsonString;

Why aren't we using `escapeShellArg` anymore?

edit: Nevermind, I think I see now. We're generating a JSON string that happens to have interpolatable bash variables in it. This feels problematic to me. Is there a chance there are other `$` variables just randomly in our resulting JSON, and letting bash try to treat them as variables is going to do the wrong thing (either error out, or worse, silently return an empty string)?

I experimented with a different approach that doesn't rely upon bash string interpolation. What do you think of this? https://github.com/NixOS/nixpkgs/commit/e2ce674954bfaf62e9aecc281c05303062c1dc59 (I've confirmed that `nix-build --attr nixosTests.syncthing-folders` still passes with this change. Thanks for writing the test!)
