From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: mark as broken on darwin
Date: Sun, 12 Jan 2025 02:46:04 +0000
Message-ID: <372517.c2585553654@nixpkgs.nixlore.dev>
In-Reply-To: <372517@nixpkgs.nixlore.dev>
References: <372517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372517#issuecomment-2585553654
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> ```
> /tmp/nix-build-onnxruntime-1.18.1.drv-4/source/onnxruntime/core/session/inference_session.cc:2700:18: error: implicit capture of 'this' with a capture default of '=' is deprecated [-Werror,-Wdeprecated-this-capture]
>  2700 |         status = Run(*run_options, feed_names, feeds, fetch_names, fetches);
>       |                  ^
> ```

seems like a warning as error -- would've been better to just disable the warnings as errors given compiler bumps add more warnings. `NIX_CFLAGS_COMPILE = "-Wno-error";` would've fixed this.
