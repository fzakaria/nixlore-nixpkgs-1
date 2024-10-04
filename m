From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.ini: disable merging as list by default
Date: Fri, 04 Oct 2024 15:25:16 +0000
Message-ID: <346299.rc1787884140@nixpkgs.nixlore.dev>
In-Reply-To: <346299.patch.e14483d6a673@nixpkgs.nixlore.dev>
References: <346299@nixpkgs.nixlore.dev> <346299.patch.e14483d6a673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346299#discussion_r1787884140
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -222,6 +222,67 @@ in runBuildTests {
> [...]
> +    ];
> +    expected = ''
> +      [foo]
> +      bar=1, 2
> +    '';
> +  };
> +
> +  iniMergeNoHandle = shouldFail {

Maybe `NoHandle` → `NoLists` would be a bit clearer for these assertion tests?
