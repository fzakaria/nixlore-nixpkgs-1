From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Thu, 14 Dec 2023 17:04:16 +0000
Message-ID: <272395.rc1426998981@nixpkgs.nixlore.dev>
In-Reply-To: <272395.patch.79618ff8cbfb@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.patch.79618ff8cbfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1426998981
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -110,54 +109,67 @@ pub fn check_values(
>              String::from_utf8_lossy(&result.stdout)
>          ))?;
>  
> -    Ok(validation::sequence_(package_names.iter().map(
> -        |package_name| {
> +    Ok(
> +        validation::sequence(package_names.iter().map(|package_name| {

I think this `iter()` can be `into_iter()` if you want.
