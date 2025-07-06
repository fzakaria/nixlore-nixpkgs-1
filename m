From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: bump deps and add more logging
Date: Sun, 06 Jul 2025 01:19:25 +0000
Message-ID: <422798.rc2187877762@nixpkgs.nixlore.dev>
In-Reply-To: <422798.patch.c776e574d4da@nixpkgs.nixlore.dev>
References: <422798@nixpkgs.nixlore.dev> <422798.patch.c776e574d4da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422798#discussion_r2187877762
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -123,7 +123,14 @@ impl From<&Action> for &'static str {
> [...]
> +    let code = match std::io::Error::last_os_error().raw_os_error().unwrap_or(1) {
> +        // Ensure that even if errno did not point to a helpful error code, we still have a
> +        // non-zero exit code
> +        0 => 1,
> +        other => other,
> +    };
> +
> +    std::process::exit(code);

This is more of a fix. You should call it that I think
