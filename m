From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Tue, 18 Mar 2025 14:10:39 +0000
Message-ID: <390624.rc2001148064@nixpkgs.nixlore.dev>
In-Reply-To: <390624.rc1999791213@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev> <390624.rc1999791213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2001148064
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -1950,21 +1983,6 @@
> [...]
> -  ],
> -  "ssec-pkgs-ociTools-buildContainer-inputs": [
> -    "index.html#ssec-pkgs-ociTools-buildContainer-inputs"
> -  ],
> -  "ssec-pkgs-ociTools-buildContainer-examples": [
> -    "index.html#ssec-pkgs-ociTools-buildContainer-examples"
> -  ],
> -  "ex-ociTools-buildContainer-bash": [

You've added an error not a warning, which forces users to migrate on update rather than giving a release cycle worth of advance time, which we typically do with changes of such scope.

For the documentation, this is the same. One thing you could do is take all the removed locations (the items within the lists that have been deleted) and gather them under a new identifier (the key in this JSON) that is referred to from the release note (see https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2001413935).
