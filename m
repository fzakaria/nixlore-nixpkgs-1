From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: 2.1 -> 2.1.2
Date: Wed, 18 Oct 2023 15:27:29 +0000
Message-ID: <261441.rc1364086586@nixpkgs.nixlore.dev>
In-Reply-To: <261441.rc1364077484@nixpkgs.nixlore.dev>
References: <261441@nixpkgs.nixlore.dev> <261441.rc1364077484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261441#discussion_r1364086586
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texmacs/default.nix b/pkgs/applications/editors/texmacs/default.nix
> @@ -8,39 +8,61 @@
> [...]
> -  nativeBuildInputs = [ cmake pkg-config ];
> +  postPatch = common.postPatch + ''
> +    substituteInPlace configure \
> +      --replace "-mfpmath=sse -msse2" ""
> +  '';
> +
> +  nativeBuildInputs = [
> +    guile_1_8

Yes, setting `strictDeps = true;` will reveal this.
