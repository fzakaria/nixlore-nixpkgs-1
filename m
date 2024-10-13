From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] couchbase-shell: init at 1.0.0
Date: Sun, 13 Oct 2024 11:04:06 +0000
Message-ID: <347727.rc1798252389@nixpkgs.nixlore.dev>
In-Reply-To: <347727.patch.58d3118e612e@nixpkgs.nixlore.dev>
References: <347727@nixpkgs.nixlore.dev> <347727.patch.58d3118e612e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347727#discussion_r1798252389
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/couchbase-shell/package.nix b/pkgs/by-name/co/couchbase-shell/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Couchbase Shell (cbsh) is a modern, productive and fun shell for Couchbase Server and Cloud.";
> +    homepage = "https://couchbase.sh/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ petrkozorezov ];
> +    mainProgram = "cbsh";
> +  };

What platforms has this been tested on? Set them in `meta.plaforms`. Nested `with`s should also not be used.

```suggestion
  meta = {
    description = "Shell for Couchbase Server and Cloud";
    homepage = "https://couchbase.sh/";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ petrkozorezov ];
    mainProgram = "cbsh";
  };
```
