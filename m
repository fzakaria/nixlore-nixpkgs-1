From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.groq: init at 0.11.0
Date: Tue, 17 Sep 2024 01:56:21 +0000
Message-ID: <341587.rc1762171101@nixpkgs.nixlore.dev>
In-Reply-To: <341587.patch.8ff2225756a4@nixpkgs.nixlore.dev>
References: <341587@nixpkgs.nixlore.dev> <341587.patch.8ff2225756a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341587#discussion_r1762171101
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-27mu/t84jd1IAex78+un9e22eUj+wM0oKdlyRAWfQqc=";
> +  };
> +
> +  patches = [ ./ignore-warnings-pytest.patch ];

We can ignore `DeprecationWarning` with the following option.
```
pytestFlagsArray = [ "-Wignore::DeprecationWarning" ];
```
