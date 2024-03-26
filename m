From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Tue, 26 Mar 2024 07:01:07 +0000
Message-ID: <294641.rc1538678779@nixpkgs.nixlore.dev>
In-Reply-To: <294641.rc1536904306@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev> <294641.rc1536904306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#discussion_r1538678779
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sunshine.nix b/nixos/tests/sunshine.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  enableOCR = true;
> +
> +  testScript = ''
> +    # start the tests, wait for sunshine to be up
> +    start_all()
> +    sunshine.wait_for_open_port(48010,"localhost")
> +    sunshine.sleep(5)

This might be an opportunity to contribute support for systemd notifications, so we can use `Type=notify` for the service
