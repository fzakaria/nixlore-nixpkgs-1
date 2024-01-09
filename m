From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] check-by-name: Refactor to prepare for enforcing `pkgs/by-name`, make `--base` required
Date: Tue, 09 Jan 2024 18:40:43 +0000
Message-ID: <278805.rc1446469492@nixpkgs.nixlore.dev>
In-Reply-To: <278805.rc1444967677@nixpkgs.nixlore.dev>
References: <278805@nixpkgs.nixlore.dev> <278805.rc1444967677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278805#discussion_r1446469492
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -103,74 +118,88 @@ pub fn check_values(
> [...]
>      }
>      // Parse the resulting JSON value
> -    let actual_files: HashMap<String, AttributeInfo> = serde_json::from_slice(&result.stdout)
> +    let attributes: Vec<(String, ByNameAttribute)> = serde_json::from_slice(&result.stdout)
>          .context(format!(
>              "Failed to deserialise {}",
>              String::from_utf8_lossy(&result.stdout)
>          ))?;

Done throughout the codebase in https://github.com/NixOS/nixpkgs/pull/278805/commits/a1db0cdf9bb5e90727eb1c455da448fb21bab91e :)
