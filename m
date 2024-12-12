From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-365: init at 12.8.2.17001
Date: Thu, 12 Dec 2024 18:16:09 +0000
Message-ID: <329296.rc1882671070@nixpkgs.nixlore.dev>
In-Reply-To: <329296.patch.715e558c85fd@nixpkgs.nixlore.dev>
References: <329296@nixpkgs.nixlore.dev> <329296.patch.715e558c85fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329296#discussion_r1882671070
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpsoffice-365/update.sh b/pkgs/by-name/wp/wpsoffice-365/update.sh
> @@ -0,0 +1,21 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash --pure --keep GITHUB_TOKEN -p nix curl cacert nix-prefetch-git jq
> +
> +download_json=$(curl 'https://plus.wps.cn/ops/opsd/api/v2/policy' --compressed -X POST -H 'User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:127.0) Gecko/20100101 Firefox/127.0' -H 'Accept: application/json' -H 'Accept-Language: en-US,en;q=0.5' -H 'Accept-Encoding: gzip, deflate, br, zstd' -H 'Content-Type: application/json;charset=utf-8' -H 'Origin: https://365.wps.cn' -H 'DNT: 1' -H 'Connection: keep-alive' -H 'Referer: https://365.wps.cn/' -H 'Sec-Fetch-Dest: empty' -H 'Sec-Fetch-Mode: cors' -H 'Sec-Fetch-Site: same-site' -H 'TE: trailers' --data-raw '{"entity_param":[{"window_key":"wps365_download_pc_muti"}]}')
> +arm64_url=$(echo $download_json | jq '.windows[0].data[3].value | fromjson | .[5].links[0].packageList[0].link' | sed 's/"//g')
> +amd64_url=$(echo $download_json | jq '.windows[0].data[3].value | fromjson | .[5].links[1].packageList[0].link' | sed 's/"//g')

```suggestion
arm64_url=$(echo $download_json | jq '.windows[0].data[3].value | fromjson | .[] | select(.downloadtype == "linuxintegrate") | .links[0].packageList[0].link' | sed 's/"//g')
amd64_url=$(echo $download_json | jq '.windows[0].data[3].value | fromjson | .[] | select(.downloadtype == "linuxintegrate") | .links[1].packageList[0].link' | sed 's/"//g')
```
More robust, the original index didn't work
