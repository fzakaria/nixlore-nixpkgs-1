From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 26 Oct 2026 07:36:26 +0000
Message-ID: <363992.rc4374898368@nixpkgs.nixlore.dev>
In-Reply-To: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r4374898368
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +  pname = "zen-browser";
> +  packageVersion = version;
> +  version = firefoxVersion;
> +  applicationName = "zen";
> +  binaryName = "zen";
> +  branding = "browser/branding/release";
> +
> +  src = patchedSrc;

non blocker: could we bring over the extended JetStream PGO corpus from #578360 ?

the shared builder already provides PGO/LTO, and the prepared source includes Zen UI training. the additional piece is fetching the corpus pinned in ff's `taskcluster/kinds/fetch/benchmarks.yml` and passing it to `profileserver.py` with `--extended-corpus` when PGO is enabled.

this aligns the training workload more closely with upstreams linux release build but i haven't measured a runtime perf improvement, so i'm proposing this as a non blocker that can also be a follow up.
