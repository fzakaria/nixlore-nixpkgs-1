From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: Add apiKeyFile option (#401745)
Date: Thu, 03 Dec 2026 10:38:31 +0000
Message-ID: <401900.rc4783415438@nixpkgs.nixlore.dev>
In-Reply-To: <401900.patch.32dc2cc9c068@nixpkgs.nixlore.dev>
References: <401900@nixpkgs.nixlore.dev> <401900.patch.32dc2cc9c068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401900#discussion_r4783415438
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/init.nix b/nixos/tests/syncthing/init.nix
> @@ -30,9 +30,9 @@ in
> [...]
> -    assert "testFolder" in config
> -    assert "${testId}" in config
> -    assert "guiUser" in config
> -    assert "theNewCustomApiKey" in config
> +    t.assertIn("testFolder", config, "Test Folder Missing")
> +    t.assertIn("${testId}", config, "Test ID Missing")
> +    t.assertIn("guiUser", config, "GUI User Missing")
> +    t.assertIn("theNewCustomApiKey", config, "Wrong API Key")

That's a distinct change from the `--rawfile data` usage of `curl`. Please justify it in a separate commit.
