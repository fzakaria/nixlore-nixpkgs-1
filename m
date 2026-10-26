From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 26 Oct 2026 11:30:45 +0000
Message-ID: <363992.rc4376726939@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc4374672050@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc4374672050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r4376726939
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +      pname = "zen-browser-ffprefs";
> +      inherit (finalAttrs) version src cargoRoot;
> +      hash = "sha256-DZMwxeulQiIiSATU0MoyqiUMA0USZq6umhkr67hZH1Q=";
> +    };
> +    cargoRoot = "tools/ffprefs";
> +
> +    # Requires surfer deps still because surfer is still in package.json
> +    postPatch = ''

I still don't quite agree with this, this piece of code is patching logic which belongs in `patchPhase`. Maybe I am wrong, others free free to comment.
