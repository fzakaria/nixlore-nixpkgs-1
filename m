From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Tue, 21 May 2024 15:31:38 +0000
Message-ID: <313408.rc1608536489@nixpkgs.nixlore.dev>
In-Reply-To: <313408.patch.e69074616b59@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev> <313408.patch.e69074616b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#discussion_r1608536489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/python-interpreter-table/default.nix b/doc/doc-support/python-interpreter-table/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +in pkgs.runCommand "python-table-md" { inherit paths data; } ''
> +  export PATH=$PATH:$paths
> +  cat $data \
> +    | jq -r '(${headers} | (., map(length*"-"))), (.[] | ${keys}) | @tsv' -- \
> +    | column -t -s$'\t' -o ' | ' \
> +    | awk '{print "| "$0" |"}' > $out
> +''

Missing final new line
