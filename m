From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs.formats: Add HOCON format generator
Date: Thu, 01 Feb 2024 20:39:39 +0000
Message-ID: <280322.rc1475122042@nixpkgs.nixlore.dev>
In-Reply-To: <280322.rc1473468064@nixpkgs.nixlore.dev>
References: <280322@nixpkgs.nixlore.dev> <280322.rc1473468064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280322#discussion_r1475122042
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

I don't think there's a single place in the docs that points this out. I believe these were my reasons for the escapes. Should I add it as a comment?

- `\` is there for ensuring existing escapes are correct.
- `"` is there because the entire string will get wrapped.
- `\n` is there because wrapping the string with `"` implies a single line string.
- `\t` might not even be necessary. Maybe I should remove it?
