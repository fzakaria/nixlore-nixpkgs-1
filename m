From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepfilternet: init at 0.5.6
Date: Tue, 06 Feb 2024 16:10:12 +0000
Message-ID: <276460.rc1480124385@nixpkgs.nixlore.dev>
In-Reply-To: <276460.patch.db815d5e61ec@nixpkgs.nixlore.dev>
References: <276460@nixpkgs.nixlore.dev> <276460.patch.db815d5e61ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276460#discussion_r1480124385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepfilternet/package.nix b/pkgs/by-name/de/deepfilternet/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  # only the ladspa plugin part has been packaged so far...
> +
> +  buildAndTestSubdir = "ladspa";
> +
> +  postInstall = ''
> +    mkdir $out/lib/ladspa
> +    mv $out/lib/libdeep_filter_ladspa.so $out/lib/ladspa/libdeep_filter_ladspa.so

If replacing .so with the stdenv.hostPlatform.extensions.sharedLibrary variable doesn't fix Darwin, we could just mark it broken.
