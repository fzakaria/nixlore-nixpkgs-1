From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Fri, 27 Sep 2024 09:41:41 +0000
Message-ID: <339059.rc1778337617@nixpkgs.nixlore.dev>
In-Reply-To: <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1778337617
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      "Authentication"
> +      "2FA"
> +    ];
> +    mimeTypes = [ "x-scheme-handler/enteauth" ];
> +    startupNotify = false;
> +  };
> +
> +  postInstall = ''

```suggestion
  # added to `PATH` by `makeWrapper`
  runtimeInputs = [
    xdg-user-dirs
  ];

  postInstall = ''
        wrapProgram $out/bin/ente_auth \
          --prefix PATH : ${lib.makeBinPath runtimeInputs}

```

As suggested in my latest comment, untested.
