From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs.formats: Add HOCON format generator
Date: Thu, 01 Feb 2024 20:52:13 +0000
Message-ID: <280322.rc1475132926@nixpkgs.nixlore.dev>
In-Reply-To: <280322.rc1473466944@nixpkgs.nixlore.dev>
References: <280322@nixpkgs.nixlore.dev> <280322.rc1473466944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280322#discussion_r1475132926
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

According to https://github.com/lightbend/config/blob/main/HOCON.md, it seems to use the same numbers as JSON, including the fact that there's no distinction between floats and ints:

> - values have possible types: string, number, object, array, boolean, null
> - allowed number formats matches JSON; as in JSON, some possible floating-point values are not represented, such as NaN

So it seems like it should be fine to ditch `HOCONValue::{Int,Float}` in favor of `HOCONValue::Number` and use `serde_json` to serialise its value.
