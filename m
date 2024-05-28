From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kube-state-metrics: init at 2.12.0
Date: Tue, 28 May 2024 12:38:23 +0000
Message-ID: <314208.rc1617173374@nixpkgs.nixlore.dev>
In-Reply-To: <314208.patch.e20a245c698e@nixpkgs.nixlore.dev>
References: <314208@nixpkgs.nixlore.dev> <314208.patch.e20a245c698e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314208#discussion_r1617173374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kube-state-metrics/package.nix b/pkgs/by-name/ku/kube-state-metrics/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  vendorHash = "sha256-A/oiFEWM3TOtk4V3xpehJ+5oKSyzYKZHVlp3wjykFRA=";
> +
> +  src = fetchFromGitHub {
> +    owner = "kubernetes";
> +    repo = "kube-state-metrics";
> +    rev = "v${version}";
> +    sha256 = "sha256-EBSlufgzT4zgxTO5B0/RHHJJ2GgtU3U9ypd1QjC3knE=";
> +  };

```suggestion
  version = "2.12.0";

  src = fetchFromGitHub {
    owner = "kubernetes";
    repo = "kube-state-metrics";
    rev = "v${version}";
    hash = "sha256-EBSlufgzT4zgxTO5B0/RHHJJ2GgtU3U9ypd1QjC3knE=";
  };

  vendorHash = "sha256-A/oiFEWM3TOtk4V3xpehJ+5oKSyzYKZHVlp3wjykFRA=";
```
