From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sat, 15 Jun 2024 16:51:21 +0000
Message-ID: <316731.rc1641298580@nixpkgs.nixlore.dev>
In-Reply-To: <316731.rc1641263954@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.rc1641263954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1641298580
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  doCheck = false;
> +
> +  postInstall = ''
> +    makeWrapper ${coreutils}/bin/coreutils $out/bin/coreutils
> +    makeWrapper ${kubectl}/bin/kubectl $out/bin/kubectl
> +    makeWrapper ${eksctl}/bin/eksctl $out/bin/eksctl
> +    makeWrapper ${kind}/bin/kind $out/bin/kind
> +    makeWrapper ${k3sup}/bin/k3sup $out/bin/k3sup

I'm not too worried about whether `nuv` picks it up or not. The thing that bothers me is the executable name clash. Let's say I was a user, and had constructed this environment:

```
pkgs.mkShell {
  packages = with pkgs; [
    nuv
    (kubectl.override {
      ... # misc overrides and patches to kubectl
    })
    ...
  ];
};
```

And inside of this environment, I run `kubectl`. I would expect my shell to run the overridden one, but AFAIK there is no good guarantee that the shell won't pick up the "old kubectl" from within `${nuv}/bin` first.

From what I'm reading in the upstream README, you can specify where the binary looks for executables with the `NUV_BIN` envvar, so I suggest we do something like this instead:

```nix
postInstall = let
  nuv-bin = pkgs.symlinkJoin {
    name = "nuv-bin";
    paths = [
      coreutils
      kubectl
      eksctl
      kind
      k3sup
    ];
  };
in ''
  makeWrapper $out/bin/nuv \
    --set NUV_BIN "${nuv-bin}/bin"
'';
```

This way, we can isolate `nuv`s executables, and not mess up the rest of the environment.
