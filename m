From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] containerlab: fix version definition in LDFLAGS
Date: Sun, 04 May 2025 11:08:02 +0000
Message-ID: <404091.rc2072587389@nixpkgs.nixlore.dev>
In-Reply-To: <404091.patch.870855abfffd@nixpkgs.nixlore.dev>
References: <404091@nixpkgs.nixlore.dev> <404091.patch.870855abfffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404091#discussion_r2072587389
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/containerlab/package.nix b/pkgs/by-name/co/containerlab/package.nix
> @@ -23,9 +23,9 @@ buildGoModule rec {
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X github.com/srl-labs/containerlab/cmd.version=${version}"
> -    "-X github.com/srl-labs/containerlab/cmd.commit=${src.rev}"
> -    "-X github.com/srl-labs/containerlab/cmd.date=1970-01-01T00:00:00Z"
> +    "-X github.com/srl-labs/containerlab/cmd/version.Version=${version}"

Could also add
```
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```
so this won't happen again

https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
