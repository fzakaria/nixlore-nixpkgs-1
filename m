From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.31.0 -> 1.32.2
Date: Wed, 29 May 2024 04:23:10 +0000
Message-ID: <313092.rc1618158462@nixpkgs.nixlore.dev>
In-Reply-To: <313092.rc1611327223@nixpkgs.nixlore.dev>
References: <313092@nixpkgs.nixlore.dev> <313092.rc1611327223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313092#discussion_r1618158462
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
> @@ -10,16 +10,16 @@
> [...]
> +  version = "1.32.1";
>  
>    src = fetchFromGitHub {
>      owner = "bufbuild";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-CNt7ZfUMRQNNVusaBgEW64WH1TFYz8yEBfKksGVRVUM=";
> +    hash = "sha256-VTScGJBcrrAG5p3irMsTrW13kstiNXR/oDQ2NVX2hiI=";

@aaronjhang would you mind trying this again?

The order is important, make sure to obtain the hash after you made version and patch changes:
1. remove the patch that disables `TestWorkspaceGit`
2. in fetchFromGitHub add `leaveDotGit = true`, and fake the hash: `hash= ""`
3. try to build the package with `nix build .#buf` to obtain the hash, then replace the fake hash with it
4. build the package again to make sure it compiles
