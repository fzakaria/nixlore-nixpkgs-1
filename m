From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomacs-qt6: init (master + plugins)
Date: Tue, 26 Nov 2024 21:07:18 +0000
Message-ID: <359160.rc1859224722@nixpkgs.nixlore.dev>
In-Reply-To: <359160.patch.cf887a6a6373@nixpkgs.nixlore.dev>
References: <359160@nixpkgs.nixlore.dev> <359160.patch.cf887a6a6373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359160#discussion_r1859224722
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomacs-qt6/package.nix b/pkgs/by-name/no/nomacs-qt6/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  rev = "9a3ef35";
> +  version = "20241125-${finalAttrs.rev}";
> +
> +  src = fetchFromGitHub {
> +    owner = "nomacs";
> +    repo = finalAttrs.pname;
> +    inherit (finalAttrs) rev;
> +    fetchSubmodules = withPlugins; # NOTE: changed to true to get plugins. Does this have side effects?

Yeah, it might affect reproducibility. Check the docs, maybe it was solved.
