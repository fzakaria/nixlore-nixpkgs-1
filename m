From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: skip pre-releases in update script
Date: Fri, 26 Apr 2024 21:00:40 +0000
Message-ID: <307056.rc1581527465@nixpkgs.nixlore.dev>
In-Reply-To: <307056.patch.9ca7c0dd160b@nixpkgs.nixlore.dev>
References: <307056@nixpkgs.nixlore.dev> <307056.patch.9ca7c0dd160b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307056#discussion_r1581527465
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/update-script.sh b/pkgs/applications/networking/cluster/k3s/update-script.sh
> @@ -19,7 +19,9 @@ LATEST_TAG_RAWFILE=${WORKDIR}/latest_tag.json
>  curl --silent -f ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
>      https://api.github.com/repos/k3s-io/k3s/releases > ${LATEST_TAG_RAWFILE}
>  
> -LATEST_TAG_NAME=$(jq 'map(.tag_name)' ${LATEST_TAG_RAWFILE} | \
> +LATEST_TAG_NAME=$(cat ${LATEST_TAG_RAWFILE} | \

I have used `cat` on purpose (instead of last argument of `jq`). I want the input file to be first because it's naturally easier to understand this way. I'm optimizing for being easy to read/understand instead of performance.
