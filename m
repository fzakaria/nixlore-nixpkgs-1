From: "Skarlett" <Skarlett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/forgejo: refactor and test Forgejo Actions workflow, nixos/gitea-actions-runner: set the `$HOME` environment variable
Date: Thu, 25 Apr 2024 00:03:25 +0000
Message-ID: <303149.rc1578651787@nixpkgs.nixlore.dev>
In-Reply-To: <303149.rc1560046690@nixpkgs.nixlore.dev>
References: <303149@nixpkgs.nixlore.dev> <303149.rc1560046690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303149#discussion_r1578651787
X-GitHub-Login: Skarlett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -203,6 +203,8 @@ in
>              TOKEN = "${instance.token}";
>            } // optionalAttrs (wantsPodman) {
>              DOCKER_HOST = "unix:///run/podman/podman.sock";
> +          } // {
> +            HOME = "/var/lib/gitea-runner/${name}";

Without the addition of `HOME`, my forgejo-runner breaks, with particularly hard to debug error messages.

when using
`echo "all good"`
```
bash: .cache/act/1a25cf138c689101/act/workflow/0.sh: No such file or directory
```
When using `actions/checkout`
```
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat] [DEBUG] setupEnv => map[ACT:true ACTIONS_CACHE_URL:http://10.0.0.5:43687/ ACTIONS_RESULTS_URL:http://codex.cypress.local ACTIONS_RU>
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat] [DEBUG] evaluating expression ''
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat] [DEBUG] expression '' evaluated to 'false'
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat] [DEBUG] Skipping step 'cat testfile' due to ''
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat] [DEBUG] setupEnv => map[ACT:true ACTIONS_CACHE_URL:http://10.0.0.5:43687/ ACTIONS_RESULTS_URL:http://codex.cypress.local ACTIONS_RU>
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat] [DEBUG] evaluating expression 'always()'
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat] [DEBUG] expression 'always()' evaluated to 'true'
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat] ⭐ Run Post http://codex.cypress.local/actions/checkout@main
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat] [DEBUG] run post step for 'http://codex.cypress.local/actions/checkout@main'
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat] [DEBUG] executing remote job container: [node .cache/act/28cb059d3c646cfe/act/actions/http---codex.cypress.local-actions-checkout@m>
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   | node:internal/modules/cjs/loader:1137
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   |   throw err;
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   |   ^
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   |
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   | Error: Cannot find module '/var/lib/private/gitea-runner/host/.cache/act/28cb059d3c646cfe/hostexecutor/.cache/act/28cb059d3c646>
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   |     at Module._resolveFilename (node:internal/modules/cjs/loader:1134:15)
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   |     at Module._load (node:internal/modules/cjs/loader:975:27)
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   |     at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:128:12)
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   |     at node:internal/main/run_main_module:28:49 {
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   |   code: 'MODULE_NOT_FOUND',
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   |   requireStack: []
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   | }
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   |
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   | Node.js v18.19.1
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat]   ❌  Failure - Post http://codex.cypress.local/actions/checkout@main
Apr 24 09:24:54 cypress act_runner[570319]: [/checkout-cat] Cleaning up container for job checkout-cat
```
If you're running this on 23.11
```
systemd.services.gitea-runner-<instance>.environment.HOME = "/var/lib/gitea-runner/<instance>";
services.gitea-actions-runner.instances.<instance> = ...
```
will clear up any strange errors related to this issue.
