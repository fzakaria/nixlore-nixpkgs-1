From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-to-ntfy: init at 0-unstable-2024-10-04
Date: Mon, 07 Oct 2024 00:15:33 +0000
Message-ID: <346731.rc1789316451@nixpkgs.nixlore.dev>
In-Reply-To: <346731.patch.e8207a15c0b7@nixpkgs.nixlore.dev>
References: <346731@nixpkgs.nixlore.dev> <346731.patch.e8207a15c0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346731#discussion_r1789316451
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-to-ntfy/package.nix b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkgs,
> +  ...
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "grafana-to-ntfy";
> +  version = "0.1.0";

There doesn't seem to be any sort of stable releases upstream, and 0.1.0 seems to be a moving target. I think this versioning would be more reasonable:

```suggestion
  version = "0-unstable-2024-10-04";
```
