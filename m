From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Mon, 15 Jan 2024 15:47:23 +0000
Message-ID: <275539.rc1452533533@nixpkgs.nixlore.dev>
In-Reply-To: <275539.rc1448164491@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.rc1448164491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1452533533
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
> +        package_names: elems.iter().map(|(name, _)| name.to_owned()).collect(),

Ah I see. I don't think it's a big problem really, it's really just potentially one extra line of change in the future in case it would be renamed. And it wouldn't cause any code breakage. And we have static type checking in Rust :)
