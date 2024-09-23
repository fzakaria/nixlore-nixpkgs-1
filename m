From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile,doc/build-helpers: assert destination without a leading slash
Date: Mon, 23 Sep 2024 14:52:43 +0000
Message-ID: <343595.rc1771614040@nixpkgs.nixlore.dev>
In-Reply-To: <343595.patch.6215daa52004@nixpkgs.nixlore.dev>
References: <343595@nixpkgs.nixlore.dev> <343595.patch.6215daa52004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343595#discussion_r1771614040
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -86,6 +86,13 @@ rec {
>      , preferLocalBuild ? true
>      , derivationArgs ? { }
>      }:
> +    assert lib.assertMsg (destination != "" -> (lib.hasPrefix "/" destination && destination != "/")) ''

One nifty trick I learned recently: if you name the attrset that the function accepts (say, `@args`), you can test for a default value without specifying the default value. So if the default value changes (say, `""` to `null`) the code that's supposed to trigger if the default is specified remains good.
```suggestion
    assert lib.assertMsg (args ? destination -> (lib.hasPrefix "/" destination && destination != "/")) ''
```
This is because of the way that Nix implements default values. They're actually _not_ merged into the arguments for the attrset passed into the function -- it's not `real-args // default-args` -- rather, it's like this pseudo-code:
```
args: let 
  executable = args.executable or default-for-executable;
  ... same for all other parameters ...
in
<real_body>
```
So the name bindings are just _bindings_, they're not part of the attrset.

This CR comment is just informative; please do not apply it to this commit, which is just fine as-is.
