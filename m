From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Sun, 28 Apr 2024 21:52:42 +0000
Message-ID: <296832.rc1582400997@nixpkgs.nixlore.dev>
In-Reply-To: <296832.r2027366491@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev> <296832.r2027366491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r1582400997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gphoto2/defaults.nix b/nixos/tests/gphoto2/defaults.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +  nodes."${machineName}".programs.gphoto2.enable = true;
> +
> +  testScript = ''
> +    ${machineName}.start()
> +
> +    ${machineName}.succeed("gphoto2 --version")
> +    ${machineName}.succeed("getent group camera")

Also I am skeptical about this test. We don't even check if the program is using the group correctly. So basically the same as above.
