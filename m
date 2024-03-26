From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Tue, 26 Mar 2024 12:48:32 +0000
Message-ID: <294641.rc1539160915@nixpkgs.nixlore.dev>
In-Reply-To: <294641.rc1536904306@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev> <294641.rc1536904306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#discussion_r1539160915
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

@SuperSandro2000 I was able to remove all four `sleep`s -- was able to replace the last one with a `wait_for_console_text`. Thanks for the push to make it cleaner.
