From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Tue, 13 Aug 2024 22:05:49 +0000
Message-ID: <323927.rc1715987820@nixpkgs.nixlore.dev>
In-Reply-To: <323927.patch.122892a0488e@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.patch.122892a0488e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1715987820
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +let
> +  python3 = python311.override {
> +    self = python3;
> +    packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
> +  };
> +in
> +python3.pkgs.buildPythonApplication rec {

I don't think using `rec` here is justified. Just moved the `version` attribute in the `let..in` clause, then `inherit` it in the main body, and you'll be able to remove `rec`.
