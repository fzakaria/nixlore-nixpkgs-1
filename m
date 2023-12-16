From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 03:44:57 +0000
Message-ID: <272380.rc1428667982@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785114769@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785114769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428667982
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,154 @@
> [...]
> +    ${gradleScript} "$source"
> +  ${postBuildNoSandbox}
> +  kill -SIGINT "$MITM_CACHE_PID"
> +  for i in {0..20}; do
> +    if [ -f "$MITM_CACHE_DIR/out.json" ]; then
> +      sleep 1
> +      cp "$MITM_CACHE_DIR/out.json" _tmp_deps.json
> +      exec ${lib.getExe python3} ${./compress-deps-json.py} _tmp_deps.json "$outPath"

```suggestion
      exec ${python3.interpreter} ${./compress-deps-json.py} _tmp_deps.json "$outPath"
```
