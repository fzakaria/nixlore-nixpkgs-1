From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Mon, 22 Jan 2024 05:44:29 +0000
Message-ID: <265056.rc1461373706@nixpkgs.nixlore.dev>
In-Reply-To: <265056.rc1461311916@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.rc1461311916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1461373706
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cargoHash = "sha256-5SUVZlrXIPtlu9KBzucZDCp5t5t8Z4/Nfht2Pw5agVI=";
> +
> +  buildInputs = [
> +    libX11
> +    libXi
> +    libXtst
> +    libevdev
> +  ];

Adding `darwin.apple_sdk.frameworks.Cocoa` should suffice. However, I had to

- replace `Pid::from_raw(pid)` with `Pid::from_raw(pid as i32)` in `src/single_instance.rs` for the build to succeed, and,
- make the `assert_eq!` on floats looser in `test_points_to_angles`.

I wonder if upstream has really tested darwin support. For me, this PR is fine as is.
