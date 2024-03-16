From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf_data_converter: init at unstable-2024-03-12
Date: Sat, 16 Mar 2024 20:01:19 +0000
Message-ID: <296072.rc1527242560@nixpkgs.nixlore.dev>
In-Reply-To: <296072.patch.07224e8649ed@nixpkgs.nixlore.dev>
References: <296072@nixpkgs.nixlore.dev> <296072.patch.07224e8649ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296072#discussion_r1527242560
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  bazelTargets = [ "src:perf_to_profile" ];
> +
> +  bazelTestTargets = ["src:all"];
> +
> +  buildAttrs = {
> +    installPhase = ''
> +      mkdir -p "$out/bin"
> +      install bazel-bin/src/perf_to_profile "$out/bin"

```suggestion
      runHook preInstall
      install -Dm555 -t "$out/bin" bazel-bin/src/perf_to_profile
      runHook postInstall
```
