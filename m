From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib/textClosures
Date: Tue, 29 Oct 2024 15:36:32 +0000
Message-ID: <351872.rc1821078504@nixpkgs.nixlore.dev>
In-Reply-To: <351872.patch.8a4962e05d44@nixpkgs.nixlore.dev>
References: <351872@nixpkgs.nixlore.dev> <351872.patch.8a4962e05d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351872#discussion_r1821078504
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
> @@ -46,18 +46,29 @@ let
> [...]
> +
> +    :::{.note}
> +    The interface of this function is kind of messed up, since
> +    it's way too overloaded and almost but not quite computes a
> +    topological sort of the depstrings.
> +    :::
> +  */
>    textClosureList = predefined: arg:

To me, this seems to be what the function is doing. It is used this way in `php.buildEnv` in order to sort import statements by the order they depend on each other. However I'm not the maintainer or a direct user of the function, so please take it with a grain of salt.

Is it okay to use the AttrsOf notation? Also, I'm not sure what was meant with the "almost but not quite computes a topological sort" comment. I wonder if there are some edge cases left over or if it's just that it doesn't fill the formal definition of a topological sort somehow.

````
/**
    Topologically sort a collection of dependent strings.
    Only depstrings listed in `arg` and their dependencies will be included in the result.

    # Inputs

    `predefined`

    : 1\. Function argument

    `arg`

    : 2\. Function argument

    # Type

    ```
    textClosureList :: AttrsOf { deps :: [String], text :: String } -> [String] -> [String]
    ```

    # Examples
    :::{.example}
    ## `lib.stringsWithDeps.textClosureList` usage example

    ```nix
    textClosureList {
      a = {
        deps = [ "b" "c" "e" ];
        text = "a: depends on b, c and e";
      };
      b = {
        deps = [ ];
        text = "b: no dependencies";
      };
      c = {
        deps = [ "b" ];
        text = "c: depends on b";
      };
      d = {
        deps = [ "c" ];
        text = "d: not being depended on by anything in `arg`";
      };
      e = {
        deps = [ "c" ];
        text = "e: depends on c, depended on by a, not in `arg`";
      };
    } [
      "a"
      "b"
      "c"
    ]
    => [
      "b: no dependencies"
      "c: depends on b"
      "e: depends on c, depended on by a, not in `arg`"
      "a: depends on b, c and e"
    ]
    ```

    :::
  */
````
