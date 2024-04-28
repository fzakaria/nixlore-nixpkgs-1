From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Sun, 28 Apr 2024 21:52:07 +0000
Message-ID: <296832.rc1582400932@nixpkgs.nixlore.dev>
In-Reply-To: <296832.r2027366491@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev> <296832.r2027366491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r1582400932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gphoto2/custom-group-name.nix b/nixos/tests/gphoto2/custom-group-name.nix
> @@ -0,0 +1,22 @@
> [...]
> +  testScript = ''
> +    ${machineName}.start()
> +
> +    ${machineName}.succeed("gphoto2 --version")
> +    ${machineName}.succeed("getent group my-group")
> +
> +    # Make sure it doesn't also create the default group
> +    ${machineName}.fail("getent group camera")

Running the program with --version is supposed to be done in passthru with the helper. Checking if the group is created doesn't add much value especially if we need to start an entire VM for that. We should do a proper integration test if the program works as intended or drop this.
