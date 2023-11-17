From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Fri, 17 Nov 2023 00:30:32 +0000
Message-ID: <267461.rc1396533396@nixpkgs.nixlore.dev>
In-Reply-To: <267461@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1396533396
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    psutil
> +    bash
> +  ];
> +
> +  prePatch = ''
> +    substituteInPlace marcel/op/bash.py experiments/signal_propagation.py marcel/op/edit.py experiments/cp_behavior.py experiments/popen_stdout_stderr.py \
> +        --replace '/bin/bash' ${bash}/bin/bash
> +  '';

```suggestion
```

Can be removed when updating to `v0.20.0`
