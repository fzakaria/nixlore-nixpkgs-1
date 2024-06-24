From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 08:35:08 +0000
Message-ID: <321521.rc1650579097@nixpkgs.nixlore.dev>
In-Reply-To: <321521.rc1650489074@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.rc1650489074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1650579097
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  bash,
> +  shellcheck,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "vmctl";
> +  version = "1";

I see. In that case, I don't think we should mark it as version `1`. Even if the code itself happens to be stable on the main branch, being accurate in the version tagging is important for other reasons, e.g. for not notifying other distros about non-existent updates in [repology](https://repology.org/). By our [version scheme](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming), the version should be `v0.99-unstable-2024-05-14`
