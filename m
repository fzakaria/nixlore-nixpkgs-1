From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Mon, 17 Mar 2025 22:53:25 +0000
Message-ID: <390624.rc1999791213@nixpkgs.nixlore.dev>
In-Reply-To: <390624.patch.51ff9d88b968@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev> <390624.patch.51ff9d88b968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r1999791213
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

Please don't delete anchors but create redirects by moving those old locations into the lists of the new identifiers. That way users who have bookmarked these will automatically be pointed to the new thing instead of to nowhere.


Also for such a substantial change, please add a release note. I'd even consider leaving the old interface in place with a deprecation warning, because simply removing it will break setups that rely on it.
