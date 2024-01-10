From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Wed, 10 Jan 2024 18:30:27 +0000
Message-ID: <275539.rc1447774360@nixpkgs.nixlore.dev>
In-Reply-To: <275539.rc1446684175@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.rc1446684175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1447774360
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -203,7 +276,7 @@ pub fn check_values(
>      ));
>  
>      Ok(check_result.map(|elems| ratchet::Nixpkgs {
> -        package_names,
> -        package_map: elems.into_iter().collect(),
> +        attribute_names: elems.iter().map(|(name, _)| name.to_owned()).collect(),

(see https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1447773976)
