From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Tue, 09 Jan 2024 22:25:53 +0000
Message-ID: <275539.rc1446685107@nixpkgs.nixlore.dev>
In-Reply-To: <275539.patch.aa7dd0b5964f@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.patch.aa7dd0b5964f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1446685107
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -133,30 +148,86 @@ pub fn check_values(
> [...]
> +                    // This is a bit of an odd case: We don't even _know_ whether this attribute
> +                    // would qualify for using pkgs/by-name. We can either:
> +                    // - Assume it's not using pkgs/by-name, which has the problem that if a
> +                    //   package evaluation gets broken temporarily, the fix can remove it from
> +                    //   pkgs/by-name again
> +                    // - Assume it's using pkgs/by-name already, which has the problem that if a
> +                    //   package evaluation gets broken temporarily, fixing it requires a move to
> +                    //   pkgs/by-name

Future ratchets might try to drive this number down, I might imagine.
