From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonobuoy: update metadata, add update script and version test
Date: Mon, 11 Dec 2023 10:38:44 +0000
Message-ID: <273307.rc1422277021@nixpkgs.nixlore.dev>
In-Reply-To: <273307.patch.5b9fbcd1b2ea@nixpkgs.nixlore.dev>
References: <273307@nixpkgs.nixlore.dev> <273307.patch.5b9fbcd1b2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273307#discussion_r1422277021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/update.sh b/pkgs/applications/networking/cluster/sonobuoy/update.sh
> @@ -0,0 +1,38 @@
> [...]
> +    jq -j '.object.type, " ", .object.sha, "\n"'
> +)
> +
> +if [[ "${type}" == "commit" ]]; then
> +    sha="${tag_sha}"
> +else
> +    sha=$(
> +        curl -fsSL "https://api.github.com/repos/${owner}/${repo}/git/tags/${tag_sha}" |

same here
