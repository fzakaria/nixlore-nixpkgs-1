From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Re-enable some tests
Date: Sun, 29 Sep 2024 00:47:22 +0000
Message-ID: <338070.rc1779825552@nixpkgs.nixlore.dev>
In-Reply-To: <338070.patch.0b1ffdb47af4@nixpkgs.nixlore.dev>
References: <338070@nixpkgs.nixlore.dev> <338070.patch.0b1ffdb47af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338070#discussion_r1779825552
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -172,20 +172,6 @@ buildPythonApplication rec {
>  
>    # skip failing tests due to darwin sandbox
>    preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    substituteInPlace kitty_tests/file_transmission.py \
> -      --replace test_file_get dont_test_file_get \
> -      --replace test_path_mapping_receive dont_test_path_mapping_receive \
> -      --replace test_transfer_send dont_test_transfer_send

This test seems flaky, so we should disable it for now.
https://github.com/NixOS/nixpkgs/pull/338070/checks?check_run_id=30805790618
