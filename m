From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-cmd: init at 0.17.4
Date: Tue, 27 Feb 2024 21:44:22 +0000
Message-ID: <291665.rc1505047497@nixpkgs.nixlore.dev>
In-Reply-To: <291665.patch.8f02dc336ad2@nixpkgs.nixlore.dev>
References: <291665@nixpkgs.nixlore.dev> <291665.patch.8f02dc336ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291665#discussion_r1505047497
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obs-cmd/package.nix b/pkgs/by-name/ob/obs-cmd/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "obs-cmd";
> +  version = "0.17.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "grigio";
> +    repo = pname;

The general sentiment is to avoid re-using `pname` (see #277994 for details).
```suggestion
    repo = "obs-cmd";
```
