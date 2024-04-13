From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedx-cli: init at 0.25.0; sbom-utility: init at 0.15.0
Date: Sat, 13 Apr 2024 19:48:40 +0000
Message-ID: <299753.rc1564221199@nixpkgs.nixlore.dev>
In-Reply-To: <299753.patch.3935b40f3c09@nixpkgs.nixlore.dev>
References: <299753@nixpkgs.nixlore.dev> <299753.patch.3935b40f3c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299753#discussion_r1564221199
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyclonedx-cli/package.nix b/pkgs/by-name/cy/cyclonedx-cli/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildDotnetModule rec {
> +  pname = "cyclonedx-cli";
> +  version = "0.25.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "CycloneDX";
> +    repo = "${pname}";
> +    rev = "v${version}";

Helps to avoid branch/tag confusion.

```suggestion
    rev = "refs/tags/v${version}";
```
