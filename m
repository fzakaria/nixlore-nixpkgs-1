From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: 2.22.1 -> 2.25.0
Date: Mon, 15 Jul 2024 16:44:25 +0000
Message-ID: <280260.rc1678125939@nixpkgs.nixlore.dev>
In-Reply-To: <280260.rc1677972747@nixpkgs.nixlore.dev>
References: <280260@nixpkgs.nixlore.dev> <280260.rc1677972747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280260#discussion_r1678125939
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kluctl/default.nix b/pkgs/applications/networking/cluster/kluctl/default.nix
> @@ -1,32 +1,41 @@
> [...]
>  
>    ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
>  
>    # Depends on docker
>    doCheck = false;
>  
> +  buildInputs = [
> +    python3

I was under the impression that adding it to `buildInputs` was required as it is now a runtime dependency. It seems to still work if I leave out the `buildInputs` and specify `${lib.makeBinPath [ python3 ]}` later in the `wrapProgram` call.
Can you confirm if that is the change you want?
EDIT: Nevermind, saw that you were suggesting exactly that in the other review, will commit accordingly.
