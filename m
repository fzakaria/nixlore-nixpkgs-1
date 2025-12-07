From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 07 Dec 2025 05:57:59 +0000
Message-ID: <423945.rc2595990868@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2595990868
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/update.nix b/pkgs/by-name/re/regina-normal/update.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  release=$(curl --silent --show-error --fail ${url})
> +  version=$(echo $release | jq -r '.name' | cut -d' ' -f2)
> +
> +  if [[ "${version}" = "$version" ]]; then
> +      echo "The new version same as the old version."
> +      exit 0
> +  fi

```suggestion
  if [[ "$version" = "$old_version" ]]; then
      echo "New version same as old version, nothing to do." >&2
      exit 0
  fi
```
