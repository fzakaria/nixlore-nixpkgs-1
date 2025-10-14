From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 14 Oct 2025 14:57:10 +0000
Message-ID: <421125.rc2429508543@nixpkgs.nixlore.dev>
In-Reply-To: <421125.rc2416956320@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.rc2416956320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2429508543
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -190,7 +185,15 @@ lib.makeOverridable (
>              "FETCHGIT_HTTP_PROXIES"
>            ];
>  
> -        inherit preferLocalBuild meta allowedRequisites;
> +        inherit preferLocalBuild allowedRequisites;
> +
> +        meta = meta // {
> +          identifiers.purlParts = {

@YorikSar i still found a case where it is necessary, fetchFromGithub and submodules, which cause a fetcher chain.

without the latest change:
https://github.com/user-attachments/assets/b39ca9b5-f1b4-494e-80df-b84d508ff400

with:
https://github.com/user-attachments/assets/d2386bd3-96b6-4a71-9b6d-9725eeb8d8ed
