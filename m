From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: Add openusd plugin
Date: Fri, 16 May 2025 10:53:54 +0000
Message-ID: <407347.rc2092824576@nixpkgs.nixlore.dev>
In-Reply-To: <407347.patch.9f25810cd546@nixpkgs.nixlore.dev>
References: <407347@nixpkgs.nixlore.dev> <407347.patch.9f25810cd546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407347#discussion_r2092824576
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
> @@ -17,6 +20,7 @@
>    fontconfig,
>    withManual ? !stdenv.hostPlatform.isDarwin,
>    withPythonBinding ? false,
> +  withUsd ? true,

```suggestion
  withUsd ? openusd.meta.available,
```

considering it [takes 1h to build](https://hydra.nixos.org/build/297077604) it is no fun when it is broken. I have a vague memory of it being broken for some stretch of time as well.

not a blocker
