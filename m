From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240425
Date: Sun, 02 Jun 2024 09:23:53 +0000
Message-ID: <305817.rc1623365000@nixpkgs.nixlore.dev>
In-Reply-To: <305817.rc1623358934@nixpkgs.nixlore.dev>
References: <305817@nixpkgs.nixlore.dev> <305817.rc1623358934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305817#discussion_r1623365000
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -73,42 +73,51 @@ stdenv.mkDerivation rec {
> [...]
> +
>      chmod -R +w test-files
>      (cd test-files && ./setup.sh)
>  
>      export NEOMUTT_TEST_DIR=$(pwd)/test-files
> +
> +    # Remove disabled tests from test runner
> +    sed -i '/(${builtins.concatStringsSep "|" finalAttrs.disabledTests})/d' test/main.c

Thank you, @nim65s, for taking the time to have another look at this and providing feedback.

What are the reasons that `sed` should be avoided? If I'm not mistaken it is part of `stdenv`…

I thought about using `substituteInPIace` at afirst, but wanted to delete the line(s) matching a regex instead of substituting matching text as the neovim tests are defined as a preprocessor `define` that spans multiple lines with line continuation (see [`test/main.c:313f` from neomutt/neomutt](https://github.com/neomutt/neomutt/blob/main/test/main.c#L313)).

My approach to use `substituteInPlace` would be as follows:

```sh
    for test in ${builtins.concatStringsSep " " finalAttrs.disabledTests}; do
      substituteInPlace test/main.c --replace-fail "NEOMUTT_TEST_ITEM($test)" ""
    done
```

What I dislike about this approach is that it calls `substituteInPlace` for every disabled test 🙁 Is there a more nixpkgsy or elegant way?
