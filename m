From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Tue, 12 Dec 2023 13:12:02 +0000
Message-ID: <273438.rc1423972496@nixpkgs.nixlore.dev>
In-Reply-To: <273438.rc1422450315@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev> <273438.rc1422450315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#discussion_r1423972496
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pdfcpu/default.nix b/pkgs/applications/graphics/pdfcpu/default.nix
> @@ -2,16 +2,36 @@
> [...]
> +    "-X main.version=v${version}"
> +  ];
> +
> +  # ldflags based on metadata from git and source
> +  preBuild = ''
> +    ldflags+=" -X main.commit=$(cat COMMIT)"
> +    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
> +  '';

Thanks for the link to the force push comment, I noticed and read it too. Specifying the date in the `pdfcpu version` output indeed may help to differentiate between the different revisions in a bug report, but this shouldn't be a reason to change so much of the expression just in case a release has changed the commit hash it points to.

Force pushing a release will cause a hash mismatch issue in Nixpkgs, and you may find yourself unable to even discover upstream bugs :). We can only hope upstream won't force push like that again, and release a patch release instead.

As for the approach of `teller`, I haven't checked but I'm rather sure `nix-update` won't update the date along with the version. Hence, unless a new script is written dedicated to this package, the `date` attribute won't updated automatically. I don't want my package to require such an involved version bump procedure from myself.

If you prefer the `1970-01-01T00:00:00Z` date, and don't want the `(Nix)` suffix, please use it. Thanks again for updating my package!
