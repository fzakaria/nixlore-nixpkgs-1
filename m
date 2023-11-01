From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 00:49:27 +0000
Message-ID: <264593.rc1378289173@nixpkgs.nixlore.dev>
In-Reply-To: <264593.patch.a39d50f8b3a2@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.patch.a39d50f8b3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378289173
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpd-rs/default.nix b/pkgs/tools/networking/ntpd-rs/default.nix
> @@ -5,36 +5,30 @@
> [...]
> -    # seems flaky
> +    # seems flaky?
>      "--skip=algorithm::kalman::peer::tests::test_offset_steering_and_measurements"
>      # needs networking
>      "--skip=hwtimestamp::tests::get_hwtimestamp"
>    ];
>  
>    postInstall = ''

I had a look at the [changelog](https://github.com/pendulum-project/ntpd-rs/releases/tag/v1.0.0), and I couldn't find anything about the deprecation of these test programs. Have they been removed, or is there another reason you're removing this block?

I also see a note about newly introduced manpages. Maybe you could ensure these are installed correctly (unless they already are)?
