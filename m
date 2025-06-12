From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Thu, 12 Jun 2025 09:48:34 +0000
Message-ID: <412768.rc2142226327@nixpkgs.nixlore.dev>
In-Reply-To: <412768.rc2139803329@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev> <412768.rc2139803329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#discussion_r2142226327
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
> @@ -38,18 +38,23 @@ versionCheckHook(){
> [...]
> +        echo "versionCheckHook: Package \`${pname}\` does not have the \`meta.mainProgram\` attribute." \
> +            "We'll assume that the main program has the same name for now, but this behavior is deprecated," \
> +            "because it leads to surprising errors when the assumption does not hold." \
> +            "If the package has a main program, please set \`meta.mainProgram\` in its definition to make this warning go away." \
> +            "Should the binary that outputs the intended version differ from \`meta.mainProgram\`, consider setting \`versionCheckProgram\` instead." >&2
> +        cmdProgram="${!outputBin}/bin/${pname}"
> +    else
> +        echo "versionCheckHook: \$versionCheckProgram, \$NIX_MAIN_PROGRAM and \$pname are all empty, so" \

Using `$NIX_MAIN_PROGRAM` here doesn't quite line up with what developers can write in their `package.nix`.
The variables they can set are `meta.mainProgram`, `versionCheckProgram` and `pname`, so these should all appear in this message. Ideally, the casual `versionCheckHook` user shouldn't need to be aware of the env var, so I want to reference it as little as possible in user-facing messages.
