From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: make babashka interpreter and check configurable
Date: Sat, 09 Nov 2024 16:34:20 +0000
Message-ID: <354760.rc1835445605@nixpkgs.nixlore.dev>
In-Reply-To: <354760.patch.5647f0905be5@nixpkgs.nixlore.dev>
References: <354760@nixpkgs.nixlore.dev> <354760.patch.5647f0905be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354760#discussion_r1835445605
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -555,53 +556,25 @@ rec {
> [...]
> +    makeScriptWriter (
> +      (builtins.removeAttrs args [
> +        "babashka"
> +      ])
> +      // {
> +        interpreter = "${lib.getExe babashka}";
> +      }
> +    ) name;

Why not something like this to avoid the empty attribute set?

```suggestion
    name: argsOrScript:
    let babashka = argsOrScript.babashka or pkgs.babashka-unwrapped;
        defaultCheck = "${lib.getExe pkgs.clj-kondo} --lint";
    in
    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
      makeScriptWriter (
        {
          interpreter = "${lib.getExe babashka}";
          check = defaultCheck;
        } // (builtins.removeAttrs argsOrScript ["babashka"])
      ) name
    else
      makeScriptWriter {
        interpreter = "${lib.getExe babashka}";
        check = defaultCheck;
      } name argsOrScript;

```
