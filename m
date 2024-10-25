From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rtfde: fix build
Date: Fri, 25 Oct 2024 19:35:06 +0000
Message-ID: <351110.rc1817248075@nixpkgs.nixlore.dev>
In-Reply-To: <351110.rc1817245622@nixpkgs.nixlore.dev>
References: <351110@nixpkgs.nixlore.dev> <351110.rc1817245622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351110#discussion_r1817248075
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtfde/default.nix b/pkgs/development/python-modules/rtfde/default.nix
> @@ -39,8 +41,8 @@ buildPythonPackage rec {
> [...]
>    disabledTests = [
> -    # Content mismatch
> -    "test_bin_data_captured"
> +    # Malformed encapsulated RTF discovered
> +    "test_encoded_bytes_stay_encoded_character"
>    ];
>  
>    meta = with lib; {

Fixed!
