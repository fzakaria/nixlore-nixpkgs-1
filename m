From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Mon, 26 Feb 2024 23:15:00 +0000
Message-ID: <287364.rc1503428510@nixpkgs.nixlore.dev>
In-Reply-To: <287364.patch.cd5dc76d8340@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.patch.cd5dc76d8340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1503428510
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/substitute/default.nix b/pkgs/test/substitute/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    actual = substituteSilent {
> +      src = builtins.toFile "source" ''
> +        Hello world!
> +      '';
> +      # Not great that this works at all, but is supported
> +      replacements = [
> +        "--replace-fail world paul"
> +      ];

Yikes; in some ways, this seems worse than the previous test case. Since the actual test strings are the same, I did find it hard to discern the difference textually between this and the previous test case. Suggest perhaps highlighting that this one uses a list where the other uses a string? Or changing the test case data?
