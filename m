From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] check-by-name: Refactor to prepare for enforcing `pkgs/by-name`, make `--base` required
Date: Mon, 08 Jan 2024 16:32:08 +0000
Message-ID: <278805.rc1444967677@nixpkgs.nixlore.dev>
In-Reply-To: <278805.patch.a1db0cdf9bb5@nixpkgs.nixlore.dev>
References: <278805@nixpkgs.nixlore.dev> <278805.patch.a1db0cdf9bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278805#discussion_r1444967677
X-GitHub-Login: philiptaron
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

Here and throughout the crate: use `anyhow::Context::with_context` instead of `context` to avoid allocating these error strings in the non-error case.
