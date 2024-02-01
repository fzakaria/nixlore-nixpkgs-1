From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs.formats: Add HOCON format generator
Date: Thu, 01 Feb 2024 20:55:02 +0000
Message-ID: <280322.rc1475135375@nixpkgs.nixlore.dev>
In-Reply-To: <280322.rc1473468064@nixpkgs.nixlore.dev>
References: <280322@nixpkgs.nixlore.dev> <280322.rc1473468064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280322#discussion_r1475135375
X-GitHub-Login: infinisil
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

Oh actually it does mention this:

> - quoted strings are in the same format as JSON strings

So here it also seems like we should be able to just use `serde_json`'s string encoding
