From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs.formats: Add HOCON format generator
Date: Thu, 01 Feb 2024 20:42:59 +0000
Message-ID: <280322.rc1475125127@nixpkgs.nixlore.dev>
In-Reply-To: <280322.rc1473466944@nixpkgs.nixlore.dev>
References: <280322@nixpkgs.nixlore.dev> <280322.rc1473466944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280322#discussion_r1475125127
X-GitHub-Login: h7x4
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

The debug implementations for structs in `std` are unfortunately marked as unstable. The reason I'm using the debug for float specifically, is because the normal `Display` implementation for some reason drops `.0` for floats that are whole numbers. When parsed by HOCON, this would then change its type.

I was playing with the idea of copying the implementation to pin it, but it seems to depend on a tree of abstractions that is not exposed, so it feels like it costs more than the reward. Even though it's marked as unstable, I think they are unlikely to change any time soon.
