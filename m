From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud31: init at 31.0.0
Date: Sat, 01 Mar 2025 11:26:52 +0000
Message-ID: <385060.rc1976390458@nixpkgs.nixlore.dev>
In-Reply-To: <385060.rc1976388407@nixpkgs.nixlore.dev>
References: <385060@nixpkgs.nixlore.dev> <385060.rc1976388407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385060#discussion_r1976390458
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/31.json b/pkgs/servers/nextcloud/packages/31.json
> @@ -0,0 +1,422 @@
> [...]
> +    "licenses": [
> +      "agpl"
> +    ]
> +  },
> +  "maps": {
> +    "hash": "sha256-/uoM29jXqeOvOJBu3xhv+KgqPE7T03pV269fdr2Er+0=",
> +    "url": "https://github.com/nextcloud/maps/releases/download/v1.6.0-2-nightly/maps-1.6.0-2-nightly.tar.gz",
> +    "version": "1.6.0",

@transcaffeine have you by chance created 31.json from 30.json before running `generate.sh`? nc4nix only checks for updates after that and since there are no releases compatible with v31, it seems as if it's left untouched :melting_face:  

`maps` is incompatible with 31 (this makes `nextcloud-setup.service` fail hard), so I recreated the file and now it's not part of it anymore, as expected.
