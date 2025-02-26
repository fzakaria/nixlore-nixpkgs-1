From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: init at 0.1.4
Date: Wed, 26 Feb 2025 15:40:17 +0000
Message-ID: <382902.rc1971845408@nixpkgs.nixlore.dev>
In-Reply-To: <382902.rc1971819222@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev> <382902.rc1971819222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902#discussion_r1971845408
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +        # This is the last version to support swift tools 5.8 which is newest version supported by nixpkgs:
> +        # https://github.com/apple/swift-crypto/commit/35703579f63c2518fc929a1ce49805ba6134137c
> +        rev = "3.7.1";
> +        hash = "sha256-zxmHxTryAezgqU5qjXlFFThJlfUsPxb1KRBan4DSm9A=";
> +      };
> +    in
> +    ''
> +      ln -s ${swift-crypto} swift-crypto

I understand but patching the code was not anyway needed here. I only wanted to make the dependency available "offline" since I have understood that online requests can't be done during the install and build phases.

I found [this method](https://github.com/mroi/aws-ssh-proxy/blob/4a77206b847cec17f0d1695551623ce7e7e6aa77/flake.nix#L51-L63) by searching `"swift-crypto" path:*.nix` from Github search and I tried to mimick it and thought that it's idiomatic way to package swift apps but I'm definitely not an expert on this topic.
