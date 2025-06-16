From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix plugins.addPlugins
Date: Mon, 16 Jun 2025 13:22:14 +0000
Message-ID: <417186.rc2150000470@nixpkgs.nixlore.dev>
In-Reply-To: <417186.rc2149856811@nixpkgs.nixlore.dev>
References: <417186@nixpkgs.nixlore.dev> <417186.rc2149856811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417186#discussion_r2150000470
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
> @@ -137,6 +137,11 @@ in
>              for exe in $out/bin/${meta.mainProgram}*; do
>                if [[ -x "$exe" ]]; then
>                  substituteInPlace $(realpath "$exe") --replace-warn '${ide.outPath}' $out
> +
> +                sh_file="$(realpath "$exe").sh"
> +                if [[ -f "$sh_file" ]]; then
> +                  substituteInPlace "$sh_file" --replace-warn '${ide.outPath}' $out
> +                fi

> there were tests added recently that check if all plugins are building.

Ah, thanks for the pointer: https://github.com/NixOS/nixpkgs/blob/0c017a5715ffd31565861b1b4130f0d695178d64/pkgs/applications/editors/jetbrains/readme.md?plain=1#L4-L10

Based on that, these attrs should test `addPlugins`...

> Did they pass with the previous PR

I've just quickly checked `` nix-build -A jetbrains.idea-community-bin.tests.plugins.all ``, and it _is_ failing on master as expected.

---

I think the issue here is that the CI doesn't know it needs to build these tests,\* and even if it did, people don't always wait for ofborg jobs before merging, because the can take a long time to be queued.

\* The CI uses the PR title to figure out which attrs ofborg should build. If the PR title starts with `"jetbrains:"` then ofborg will build `jetbrains` and `jetbrains.passthru.tests`. Neither of these will result in building `jetbrains.plugins.tests`.

I believe this also won't be picked up by `nixpkgs-review`, since that builds packages marked as "changed" in the eval CI's artifact and IIRC passthrus don't get picked up by the eval CI.

This would need to be manually triggered using `@ofborg build jetbrains.plugins.tests`, or tested locally.

If the PR title starts with `"jetbrains.plugins:"`, then `jetbrains.plugins.passthru.tests` _will_ be built; assuming people wait long enough for ofborg to build before merging.

Maybe (some) of these plugin tests should be propagated up to `jetbrains.passthru.tests`? Although the last PR was titled `"jetbrains.*:`, so even then it wouldn't have triggered the right tests. We can see [this job](https://github.com/NixOS/nixpkgs/pull/409655/checks?check_run_id=43290248675) (still running) is attempting to build `jetbrains.*` and `jetbrains.*.passthru.tests` :grin: 

_cc @wolfgangwalther: should know more about this than me_
