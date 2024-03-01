From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compiler-explorer: init at 10723
Date: Fri, 01 Mar 2024 14:24:10 +0000
Message-ID: <290706.rc1509081682@nixpkgs.nixlore.dev>
In-Reply-To: <290706.rc1508892316@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev> <290706.rc1508892316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706#discussion_r1509081682
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compiler-explorer/cfg/utils.nix b/pkgs/by-name/co/compiler-explorer/cfg/utils.nix
> @@ -0,0 +1,47 @@
> [...]
> +        return '\n'.join([f"{key}={value}" for key, value in target.items()])
> +    try:
> +        print(dot_notate(json.loads(sys.stdin.read())))
> +    except json.JSONDecodeError as e:
> +        print(f'Error parsing JSON: {e}', file=sys.stderr)
> +  '';
> +
> +  attrToDot = x: builtins.readFile (runCommand "jsonToDot.dot" { } ''

 Please do! I'm very much a newcomer, I can give it a try also, this is something I wanted to rewrite this to make nix-only, feel welcomed to work on this :)

I invited you to my nixpkgs repo, feel free to add commits.

Also, I have a PR on compiler-explorer to add support for nix, I need to work on the formatting part, maybe you can also help
