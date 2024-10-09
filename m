From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid rerequesting reviews with the new codeowners mechanism
Date: Wed, 09 Oct 2024 20:50:32 +0000
Message-ID: <347592.rc1794208353@nixpkgs.nixlore.dev>
In-Reply-To: <347592.patch.1ff83b2c9635@nixpkgs.nixlore.dev>
References: <347592@nixpkgs.nixlore.dev> <347592.patch.1ff83b2c9635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347592#discussion_r1794208353
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/get-reviewers.sh b/ci/request-reviews/get-reviewers.sh
> @@ -32,8 +34,8 @@ log "This PR touches ${#touchedFiles[@]} files"
>  # remove code owners to avoid pinging them
>  git -C "$gitRepo" show "$baseRef":"$ownersFile" > "$tmp"/codeowners
>  
> -# Associative arrays with the team/user as the key for easy deduplication
> -declare -A teams users
> +# Associative with the user as the key for easy deduplication

```suggestion
# Associative array with the user as the key for easy de-duplication
```
