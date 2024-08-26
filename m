From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystac-client: init at 0.8.3
Date: Mon, 26 Aug 2024 11:47:16 +0000
Message-ID: <337434.rc1731124114@nixpkgs.nixlore.dev>
In-Reply-To: <337434.patch.56ec187b2e4a@nixpkgs.nixlore.dev>
References: <337434@nixpkgs.nixlore.dev> <337434.patch.56ec187b2e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337434#discussion_r1731124114
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystac-client/default.nix b/pkgs/development/python-modules/pystac-client/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    pytest-console-scripts
> +    pytest-mock
> +    pytest-recording
> +    requests-mock
> +  ];
> +
> +  disabledTests = [
> +    # tests are accessing network

Is it possible to filter for tests marked `vcr`, that is, decorated with `@pytest.mark.vcr`? That should simplify the list, and clarify whether any tests are missing a marker to indicate that they need Internet access to work.
