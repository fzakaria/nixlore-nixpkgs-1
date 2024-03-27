From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: skip broken tests causing build failure
Date: Wed, 27 Mar 2024 14:36:12 +0000
Message-ID: <299394.rc1541244146@nixpkgs.nixlore.dev>
In-Reply-To: <299394.patch.4acf996fb26f@nixpkgs.nixlore.dev>
References: <299394@nixpkgs.nixlore.dev> <299394.patch.4acf996fb26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299394#discussion_r1541244146
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -60,6 +60,10 @@ python3Packages.buildPythonApplication rec {
>  
>      # fixed by https://github.com/Backblaze/B2_Command_Line_Tool/pull/915
>      "TestRmConsoleTool"
> +
> +    "TestConsoleTool"
> +    "TestNonUTF8TerminalSupport"
> +    "TestVersionConsoleTool"

These failures are probably due to `pytest 7 -> 8`.
Could you please try replacing `pytestCheckHook` with `(pytestCheckHook.override { pytest = pytest_7; })`?
Then, in general, when you disable a test, you need to write a reason.
