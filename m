From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Sun, 13 Oct 2024 03:33:49 +0000
Message-ID: <348184.rc1797987905@nixpkgs.nixlore.dev>
In-Reply-To: <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev> <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#discussion_r1797987905
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-blame-someone-else/package.nix b/pkgs/by-name/gi/git-blame-someone-else/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    '';
> +    homepage = "https://github.com/jayphelps/git-blame-someone-else";
> +    license = lib.licenses.mit;
> +    maintainers = [ "https://github.com/WGrav01" ];
> +    mainProgram = with lib.maintainers; [ wgrav01 ];
> +    platforms = lib.platforms.all;
> +  };
> +})

```suggestion
stdenv.mkDerivation {
  pname = "git-blame-someone-else";
  version = "0";

  src = fetchurl {
    url = "https://github.com/jayphelps/git-blame-someone-else/archive/refs/heads/master.zip";
    hash = "sha256-jZkUKv2SV28wsM18tCqNxoCZmLxdYH2Idh9RLibH2yA=";
  };

  doCheck = true;

  doInstallCheck = true;

  meta = {
    description = "Blame someone else for your bad code.";
    longDescription = ''
      A simple script to spoof a git commit as someone else. Created as a joke, not recommended for production use.
    '';
    homepage = "https://github.com/jayphelps/git-blame-someone-else";
    license = lib.licenses.mit;
    maintainers = [ "https://github.com/WGrav01" ];
    mainProgram = with lib.maintainers; [ wgrav01 ];
    platforms = lib.platforms.all;
  };
}
```
There is no need for the `finalAttrs` pattern if it isn't used.
