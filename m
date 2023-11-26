From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mmdebstrap: init at 1.4.0
Date: Sun, 26 Nov 2023 13:42:41 +0000
Message-ID: <270095.rc1405402546@nixpkgs.nixlore.dev>
In-Reply-To: <270095.patch.2af4ef33c621@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev> <270095.patch.2af4ef33c621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095#discussion_r1405402546
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/debian-archive-keyring/package.nix b/pkgs/by-name/de/debian-archive-keyring/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "debian-archive-keyring";
> +  version = "2023.4";
> +
> +  src = fetchFromGitLab {
> +    domain = "salsa.debian.org";
> +    owner = "release-team";
> +    repo = "${finalAttrs.pname}";

Do not parameterize pname.

```suggestion
    repo = "debian-archive-keyring";
```
