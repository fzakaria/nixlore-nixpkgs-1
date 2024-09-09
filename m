From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/validate-commit-titles: Init
Date: Mon, 09 Sep 2024 15:53:09 +0000
Message-ID: <340753.rc1750518133@nixpkgs.nixlore.dev>
In-Reply-To: <340753.patch.b26b65ceda0b@nixpkgs.nixlore.dev>
References: <340753@nixpkgs.nixlore.dev> <340753.patch.b26b65ceda0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340753#discussion_r1750518133
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/validate-commit-titles/validate.rs b/maintainers/scripts/validate-commit-titles/validate.rs
> @@ -0,0 +1,64 @@
> [...]
> +use std::{fs::read_to_string, process::{Command, Stdio, ExitCode}};
> +use regex::Regex;
> +/*
> +#!nix-shell -i rust-script -p rustc -p rust-script -p cargo -p gh -p jq --
> +*/
> +
> +fn validate(titles: Vec<&str>) -> bool {
> +    let re = Regex::new(r"^[^{]+:.+$").unwrap();

Should `{a,b}: …` be invalid? I prefer it as it is more consistent with general glob syntax. Does ofborg not handle it or something?
