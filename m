From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Sun, 12 Jan 2025 20:00:33 +0000
Message-ID: <372510.rc1912526311@nixpkgs.nixlore.dev>
In-Reply-To: <372510.patch.8fb567c1c20d@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.patch.8fb567c1c20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1912526311
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  version = "1.26";
> +
> +  disabled = python3Packages.pythonOlder "3.8";
> +
> +  # Two data sources. One for the code, another for the test data
> +  srcs = [
> +    (fetchFromGitHub {
> +      name = pname;

```suggestion
      name = "multiqc";
```
Avoid interpolating `pname`. Ditto with `sourceRoot`.
