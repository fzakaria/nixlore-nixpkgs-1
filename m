From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Tue, 14 Nov 2023 21:26:08 +0000
Message-ID: <267461.rc1393316252@nixpkgs.nixlore.dev>
In-Reply-To: <267461.rc1392796457@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.rc1392796457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1393316252
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +    dill
> +    psutil
> +  ];
> +
> +  doCheck = false;

@KUD-00 commented in the thread in the marcel repo saying that the tests write to the HOME directory: https://github.com/geophile/marcel/issues/16#issuecomment-1810423637

Maybe this would allow them to run?
```nix
preCheck = ''
    export HOME=$(mktemp -d)
'';
```
