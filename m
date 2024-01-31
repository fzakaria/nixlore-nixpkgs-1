From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs.formats: Add HOCON format generator
Date: Wed, 31 Jan 2024 21:08:22 +0000
Message-ID: <280322.rc1473466944@nixpkgs.nixlore.dev>
In-Reply-To: <280322.patch.0e65eca7c6c7@nixpkgs.nixlore.dev>
References: <280322@nixpkgs.nixlore.dev> <280322.patch.0e65eca7c6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280322#discussion_r1473466944
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/hocon/src/src/main.rs b/pkgs/pkgs-lib/formats/hocon/src/src/main.rs
> @@ -0,0 +1,234 @@
> [...]
> +
> +impl ToString for HOCONValue {
> +    fn to_string(&self) -> String {
> +        match self {
> +            HOCONValue::Null => "null".to_string(),
> +            HOCONValue::Bool(b) => b.to_string(),
> +            HOCONValue::Int(n) => n.to_string(),
> +            HOCONValue::Float(n) => format!("{:?}", n),

Are `Debug` implementations guaranteed to be stable in Rust? Otherwise can this be `{}` instead?
