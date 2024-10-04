From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 22:42:11 +0000
Message-ID: <336261.rc1788393659@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.369cfa02da5b@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.369cfa02da5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1788393659
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/request-reviews.sh b/ci/request-reviews/request-reviews.sh
> @@ -0,0 +1,76 @@
> [...]
> +baseRepo=$1
> +prNumber=$2
> +ownersFile=$3
> +
> +log "Fetching PR info"
> +prInfo=$(gh api \
> +  -H "Accept: application/vnd.github+json" \
> +  -H "X-GitHub-Api-Version: 2022-11-28" \

Worth turning this into a helper function (given the same API version header is used below) and/or document why we need to specify API version?
