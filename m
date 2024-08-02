From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Fri, 02 Aug 2024 18:48:34 +0000
Message-ID: <313995.rc1702203562@nixpkgs.nixlore.dev>
In-Reply-To: <313995.rc1702179016@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev> <313995.rc1702179016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#discussion_r1702203562
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcard/default.nix b/pkgs/development/python-modules/soundcard/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # doesn't work because there are not many soundcards in the
> +  # sandbox. See VM-test
> +  # pythonImportsCheck = [ "soundcard" ];
> +
> +  passthru.tests.vm-with-soundcard = testers.runNixOSTest ./test.nix;
> +
> +  meta = with lib; {
> +    description = "A Pure-Python Real-Time Audio Library";

See https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

`meta.description` must:

- Be short, just one sentence.
- Be capitalized.
- Not start with the definite or an indefinite article.
- Not start with the package name.
  -  More generally, it should not refer to the package name.
- Not end with a period (or any punctuation for that matter).
- Provide factual information.
  - Avoid subjective language.
