From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs.formats: Add HOCON format generator
Date: Fri, 09 Feb 2024 17:19:11 +0000
Message-ID: <280322.rc1484602608@nixpkgs.nixlore.dev>
In-Reply-To: <280322.rc1473468064@nixpkgs.nixlore.dev>
References: <280322@nixpkgs.nixlore.dev> <280322.rc1473468064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280322#discussion_r1484602608
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/hocon/src/src/main.rs b/pkgs/pkgs-lib/formats/hocon/src/src/main.rs
> @@ -0,0 +1,234 @@
> [...]
> +            HOCONInclude::ClassPath(s, r) => HOCONInclude::ClassPath(f(s), *r),
> +        }
> +    }
> +}
> +
> +fn escape_string(s: &str) -> String {
> +    s.replace('\\', "\\\\").replace('\"', "\\\"").replace('\n', "\\n").replace('\t', "\\t")
> +}

I've fixed it up. I discovered that it's a bit ambiguous how substitutions should be escaped, if at all, so I've left it unescaped for now. Hoping that the `checkPhase` catches any invalid configuration left.
