From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Thu, 28 Nov 2024 21:33:31 +0000
Message-ID: <296832.rc1862701786@nixpkgs.nixlore.dev>
In-Reply-To: <296832.rc1582400932@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev> <296832.rc1582400932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r1862701786
X-GitHub-Login: l0b0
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

Wouldn't that require simulating an actual camera device? That sounds really difficult. The value of the current test is that it does verify that the change does what it says on the tin.
