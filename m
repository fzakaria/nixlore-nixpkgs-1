From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Tue, 30 Apr 2024 11:22:49 +0000
Message-ID: <307726.rc1584615074@nixpkgs.nixlore.dev>
In-Reply-To: <307726.patch.3567088dfebd@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.patch.3567088dfebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1584615074
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -17,20 +17,26 @@
> [...]
> +, luajit
> +, luajitPackages
> +, libpulseaudio
> +, features ? []
>  }:
>  
> +let hasFeature = f: features == [ ] || builtins.elem f features;
> +in

```suggestion
let
  hasFeature = f: features == [ ] || builtins.elem f features;
in
```
`let` should be on its own line. Remember to use `[ ]` instead of `[]` everywhere else as well
