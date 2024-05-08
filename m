From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.shimmy: init at 1.3.0, python311Packages.dm-control: init at 1.0.19, python311Packages.noxe-xunitmp: init at 0.4.1
Date: Wed, 08 May 2024 00:30:52 +0000
Message-ID: <309980.rc1593240999@nixpkgs.nixlore.dev>
In-Reply-To: <309980.patch.d540e673f785@nixpkgs.nixlore.dev>
References: <309980@nixpkgs.nixlore.dev> <309980.patch.d540e673f785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309980#discussion_r1593240999
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-control/default.nix b/pkgs/development/python-modules/dm-control/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Google DeepMind's software stack for physics-based simulation and Reinforcement Learning environments, using MuJoCo";
> +    homepage = "https://github.com/google-deepmind/dm_control";
> +    changelog = "https://github.com/google-deepmind/dm_control/releases/tag/${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ GaetanLepage ];

```suggestion
  meta = {
    changelog = "https://github.com/google-deepmind/dm_control/releases/tag/${version}";
    description = "Google DeepMind's software stack for physics-based simulation and Reinforcement Learning environments, using MuJoCo";
    homepage = "https://github.com/google-deepmind/dm_control";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ GaetanLepage ];
```
