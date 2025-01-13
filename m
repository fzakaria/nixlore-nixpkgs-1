From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rzls: init at 9.0.0-preview.25052.3
Date: Mon, 13 Jan 2025 19:52:08 +0000
Message-ID: <371569.rc1913731512@nixpkgs.nixlore.dev>
In-Reply-To: <371569.patch.a058588d6c65@nixpkgs.nixlore.dev>
References: <371569@nixpkgs.nixlore.dev> <371569.patch.a058588d6c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371569#discussion_r1913731512
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rz/rzls/update.sh b/pkgs/by-name/rz/rzls/update.sh
> @@ -0,0 +1,44 @@
> [...]
> +
> +if [[ "$new_rzls_version" == "$old_rzls_version" ]]; then
> +    echo "Already up to date!"
> +    exit 0
> +fi
> +
> +buildDir=$(mktemp -d)
> +#dotnet nuget add source -n rzls "https://pkgs.dev.azure.com/azure-public/vside/_packaging/msft_consumption/nuget/v3/index.json"

It's not clear why this dead code is here.  Maybe add a TODO if it's here intentionally?
