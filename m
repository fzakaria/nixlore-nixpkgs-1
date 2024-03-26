From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Tue, 26 Mar 2024 01:55:40 +0000
Message-ID: <294641.rc1538489568@nixpkgs.nixlore.dev>
In-Reply-To: <294641.rc1536904306@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev> <294641.rc1536904306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#discussion_r1538489568
X-GitHub-Login: devusb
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

The test actually seems stable with three of them removed, but the one after Moonlight seems necessary -- since it's a GUI app (and the OCR is _super_ flaky -- it returns different results for the pairing window almost every time) -- I haven't been able to make it work without a small wait for that one.
