From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonpalace: init at 0.12.0
Date: Fri, 31 Jan 2025 08:50:57 +0000
Message-ID: <376098.rc1936885291@nixpkgs.nixlore.dev>
In-Reply-To: <376098.patch.b789945ddb4c@nixpkgs.nixlore.dev>
References: <376098@nixpkgs.nixlore.dev> <376098.patch.b789945ddb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376098#discussion_r1936885291
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonpalace/package.nix b/pkgs/by-name/mo/moonpalace/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = moonpalace;
> +    version = "v${moonpalace.version}";
> +    command = "HOME=$(mktemp -d) moonpalace --version";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru = {
    tests.version = testers.testVersion {
      package = moonpalace;
      version = "v${moonpalace.version}";
      command = "HOME=$(mktemp -d) moonpalace --version";
    };
    updateScript = nix-update-script { };
  };
```
nit
