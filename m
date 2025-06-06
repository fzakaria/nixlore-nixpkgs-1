From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Fri, 06 Jun 2025 22:51:52 +0000
Message-ID: <412880.rc2133017855@nixpkgs.nixlore.dev>
In-Reply-To: <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2133017855
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix b/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "crowdsecurity";
> +    repo = "cs-firewall-bouncer";
> +    rev = "v${version}";
> +    hash = "sha256-4fxxAW2sXGNxjsc75fd499ciuN8tjGqlpRIaHYUXwQ0=";
> +  };
> +
> +  vendorHash = "sha256-Bhp6Z2UlCJ32vdc3uINCGleZFP2WeUn/XK+Q29szUzQ=";
> +

Turns out it uses `git describe --tags` and `git rev-parse HEAD` in the Makefile to embed the version information via ldflags.

We _could_ also do this: require `gitMinimal`, set `fetchFromGitHub.leaveDotGit = true`, write those values to a temp file and clean up `.git` in `postFetch`, then `cat` them in `ldflags`.

However, I'm not sure that would be the preferred solution here. If both values are unset, the program emits an empty string instead, and if only one is set, the program emits the value is has without a separator `-`. So as far as I can tell, everything works fine if we just set the version and omit the commit hash.
```suggestion

  ldflags = [
    "-X github.com/crowdsecurity/go-cs-lib/version.Version=${src.tag}"
  ];

```
I used `src.tag` rather than `version` or `v${version}`, as the tag name is the value the program usually uses.
We don't get all the benefits of `versionCheckHook` going this way, but I still think it's a good idea to include `versionCheckHook` as a sanity check.
