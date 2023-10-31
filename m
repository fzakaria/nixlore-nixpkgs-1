From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-icons: init at unstable-2023-08-30
Date: Tue, 31 Oct 2023 14:55:06 +0000
Message-ID: <264225.rc1377723832@nixpkgs.nixlore.dev>
In-Reply-To: <264225.rc1377709506@nixpkgs.nixlore.dev>
References: <264225@nixpkgs.nixlore.dev> <264225.rc1377709506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264225#discussion_r1377723832
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    "--set"
> +    "prefix"
> +    (placeholder "out")
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pop-icon-theme
> +    hicolor-icon-theme

Yes, since they are propagated, they create symlinks in `share`.
The `cosmic-icons` inherit from both of these icon sets: https://github.com/pop-os/cosmic-icons/blob/14d8e2048087be1ad444f9b3ebb75885509f72c6/index.theme#L5
