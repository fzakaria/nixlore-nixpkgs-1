From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 16:28:38 +0000
Message-ID: <316647.rc1624746662@nixpkgs.nixlore.dev>
In-Reply-To: <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624746662
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  patches = [
> +    # Pin built-in Maven plugins to avoid checksum variations on Maven updates
> +    ./enforce-plugin-versions.patch
> +    # Avoid building platform-dependent builds which embed their own JREs
> +    ./platform-independent-only.patch
> +  ];
> +
> +  mvnHash = "sha256-kemP2gDv1CYuaoK0fwzBxdLTusarPasf2jCDQj/HPYE=";

Putting this hash right after the `src`, makes future version bumps' diffs a bit smaller, and a bit easier to review.
