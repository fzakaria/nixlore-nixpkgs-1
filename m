From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/eval: add markdown of added, removed and changed
Date: Sat, 30 Nov 2024 13:26:55 +0000
Message-ID: <360339.rc1864254042@nixpkgs.nixlore.dev>
In-Reply-To: <360339.patch.8b7ed6e105f3@nixpkgs.nixlore.dev>
References: <360339@nixpkgs.nixlore.dev> <360339.patch.8b7ed6e105f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360339#discussion_r1864254042
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -261,6 +261,11 @@ let
>            --slurpfile after ${afterResultDir}/outpaths.json \
>            > $out/changed-paths.json
>  
> +        jq -r '
> +        "## Added\n" + (.attrdiff.added | map("- \(. )") | join("\n")) + "\n" +
> +        "## Removed\n" + (.attrdiff.removed | map("- \(. )") | join("\n")) + "\n" +
> +        "## Changed\n" + (.attrdiff.changed | map("- \(. )") | join("\n")) + "\n"

```suggestion
        .attrdiff, .rebuildsByKernel | to_entries[] | "* \(.key | ascii_upcase) \(.value | length | tostring)", "  * \(.value[])"
```

How about this, will produce something like:

Edit: Update to include `.rebuildsByKernel`

---

* ADDED 0
* REMOVED 0
* CHANGED 6
  * hello
  * tests.checkpointBuildTools
  * tests.config.allowPkgsInPermittedInsecurePackages
  * tests.devShellTools.nixos
  * tests.devShellTools.unstructuredDerivationInputEnv
  * tests.devShellTools.valueToString
* DARWIN 4
  * hello
  * tests.checkpointBuildTools
  * tests.config.allowPkgsInPermittedInsecurePackages
  * tests.devShellTools.nixos
* LINUX 6
  * hello
  * tests.checkpointBuildTools
  * tests.config.allowPkgsInPermittedInsecurePackages
  * tests.devShellTools.nixos
  * tests.devShellTools.unstructuredDerivationInputEnv
  * tests.devShellTools.valueToString
