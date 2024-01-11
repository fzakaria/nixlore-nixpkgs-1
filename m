From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Thu, 11 Jan 2024 01:01:53 +0000
Message-ID: <275539.rc1448164491@nixpkgs.nixlore.dev>
In-Reply-To: <275539.patch.aa7dd0b5964f@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.patch.aa7dd0b5964f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1448164491
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -203,7 +276,7 @@ pub fn check_values(
>      ));
>  
>      Ok(check_result.map(|elems| ratchet::Nixpkgs {
> -        package_names,
> +        package_names: elems.iter().map(|(name, _)| name.to_owned()).collect(),

This is because we have the non-by-name names now too? Can we get `package_names` out of scope or something by this point?
