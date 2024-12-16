From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Mon, 16 Dec 2024 15:32:48 +0000
Message-ID: <362278.rc1887031866@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1886968140@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1886968140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1887031866
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh b/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
> @@ -0,0 +1,119 @@
> [...]
> +            echo '  }'
> +            first=false
> +        done
> +        cd ..
> +    done
> +
> +    echo ']'
> +) | jq .

Yeah, I don't see any thing concerning in the docs.  It would be a shame if they drastically changed the output all of a sudden, but that seems unlikely.

There is something in the docs for `debug`:

> where <input-value> is a compact rendition of the input value. *This format may change in the future.*

Which indicates that they are at least conscious enough of output potentially changing to warn about it.
