From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Thu, 12 Jun 2025 10:30:35 +0000
Message-ID: <412768.rc2142303388@nixpkgs.nixlore.dev>
In-Reply-To: <412768.rc2140064935@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev> <412768.rc2140064935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#discussion_r2142303388
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
> @@ -38,18 +38,23 @@ versionCheckHook(){
> [...]
> +            "We'll assume that the main program has the same name for now, but this behavior is deprecated," \
> +            "because it leads to surprising errors when the assumption does not hold." \
> +            "If the package has a main program, please set \`meta.mainProgram\` in its definition to make this warning go away." \
> +            "Should the binary that outputs the intended version differ from \`meta.mainProgram\`, consider setting \`versionCheckProgram\` instead." >&2
> +        cmdProgram="${!outputBin}/bin/${pname}"
> +    else
> +        echo "versionCheckHook: \$versionCheckProgram, \$NIX_MAIN_PROGRAM and \$pname are all empty, so" \
> +            "we don't know which program to run the versionCheckPhase upon" >&2

How about this? Just so that the full list of possibilities is clear, and sorted in order of preference

```
nixErrorLog "versionCheckHook: \$NIX_MAIN_PROGRAM, \$versionCheckProgram and \$pname are all empty, so" \
    "we don't know how to run the versionCheckPhase." \
    "To fix this, set one of \`meta.mainProgram\`, \`versionCheckProgram\` or \`pname\`."
```
