From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: skip broken tests causing build failure
Date: Wed, 27 Mar 2024 17:39:30 +0000
Message-ID: <299394.rc1541566111@nixpkgs.nixlore.dev>
In-Reply-To: <299394.rc1541244146@nixpkgs.nixlore.dev>
References: <299394@nixpkgs.nixlore.dev> <299394.rc1541244146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299394#discussion_r1541566111
X-GitHub-Login: alyraffauf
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

This worked! I pushed a new commit to the PR with these changes (and removing the unnecessarily disabled tests). Let me know if I need to make a new PR or change anything else.
