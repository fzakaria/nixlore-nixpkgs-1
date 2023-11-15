From: "KUD-00" <KUD-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Wed, 15 Nov 2023 08:44:00 +0000
Message-ID: <267461.rc1393847305@nixpkgs.nixlore.dev>
In-Reply-To: <267461.rc1392796457@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.rc1392796457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1393847305
X-GitHub-Login: KUD-00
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

I tried `export HOME=$(mktemp -d)`, and it partially solved the problem, but there're some test like this:
```bash
ls -0 ~root | map (f: f.path) failed:
    expected:
<<<['/root']>>>
    actual:
<<<['/build']>>>
```
many tests based on hardcoded '/tmp' folder, and many of them use `sudo`, i think these won't work with nix sandbox environment.

@eclairevoyant  @arcuru What do you think? Or is it better to `doCheck = false`, I have already add a comment to this line.
