From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-tui: init at 0.3.0
Date: Thu, 29 Feb 2024 00:56:41 +0000
Message-ID: <291476.rc1506852513@nixpkgs.nixlore.dev>
In-Reply-To: <291476.patch.fdd3d04748dd@nixpkgs.nixlore.dev>
References: <291476@nixpkgs.nixlore.dev> <291476.patch.fdd3d04748dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291476#discussion_r1506852513
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roon-tui/package.nix b/pkgs/by-name/ro/roon-tui/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "A Roon Remote for the terminal";
> +    homepage = "https://github.com/TheAppgineer/roon-tui";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ MichaelCDormann ];
> +    platforms = [ "x86_64-linux" ];

When you fix the platforms list this way, you are basically saying the upstream developers develop it for that specific platform only. A typical example is the `zsnes` emulator, written in x86 assembly.

I believe this is not the case here. Just remove this line:

```suggestion
```

Here around Nixpkgs we just wait for volunteers. Indeed a lot of people help keeping mpv and emacs on Darwin.

Until then, if ofborg fails then you can add something like

 ```nix
meta = { 
  . . . 
  broken = stdenv.isDarwin; # ofborg failed
}
```
