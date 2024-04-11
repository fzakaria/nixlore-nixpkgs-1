From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockutil: 3.0.2 -> 3.1.3 and refactor to build from source
Date: Thu, 11 Apr 2024 10:18:58 +0000
Message-ID: <293032.rc1560785217@nixpkgs.nixlore.dev>
In-Reply-To: <293032.patch.453aff31c66e@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev> <293032.patch.453aff31c66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032#discussion_r1560785217
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
> @@ -1,37 +1,94 @@
> [...]
> +    '';
> +  });
> +in
> +if (stdenv.system == "x86_64-darwin")
> +  # Building on x86_64 from source fails (amon other things) due to:
> +  # error: cannot load underlying module for 'Darwin'
> +  then installBinary
> +  else buildFromSource

```suggestion
if fromSource
  then buildFromSource
  else installBinary
```

This will make it a little easier to test source compilation locally without having to fork or clone nixpkgs
