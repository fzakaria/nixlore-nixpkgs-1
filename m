From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitrise: init at 2.19.0
Date: Sun, 18 Aug 2024 06:35:18 +0000
Message-ID: <332816.rc1720904624@nixpkgs.nixlore.dev>
In-Reply-To: <332816.rc1719353024@nixpkgs.nixlore.dev>
References: <332816@nixpkgs.nixlore.dev> <332816.rc1719353024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332816#discussion_r1720904624
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "bitrise-io";
> +    repo = "bitrise";
> +    rev = version;
> +    hash = "sha256-VjuDeRl/rqA7bdhn9REdxdjRon5WxHkFIveOYNpQqa8=";
> +  };
> +
> +  # many tests rely on writable $HOME/.bitrise and require network access
> +  doCheck = false;

I already have a draft PR for that, but the list of ignored tests is quite long: https://github.com/NixOS/nixpkgs/pull/333648/files#diff-6ed507756f46cf318b766f9e189a33a2c87be833e2ca6458c13b6fa43ff714dcR18

I'd rather do the clean up and refactor of the tests in the repo itself (there are distinct integration tests already, I think these failing tests should be tagged as integration tests). But I'd prefer merging this first PR with `doCheck = false`, and then iterate on it.
