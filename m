From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sql-migrate: init at 1.6.1
Date: Sun, 03 Mar 2024 22:40:41 +0000
Message-ID: <292579.rc1510416717@nixpkgs.nixlore.dev>
In-Reply-To: <292579.patch.99e38499cbb5@nixpkgs.nixlore.dev>
References: <292579@nixpkgs.nixlore.dev> <292579.patch.99e38499cbb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292579#discussion_r1510416717
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sql-migrate/package.nix b/pkgs/by-name/sq/sql-migrate/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rubenv/sql-migrate";
> +    description = "A SQL schema migration tool for Go programs";
> +    sourceProvenance = [ sourceTypes.fromSource ];
> +    license = licenses.mit;
> +    platforms = platforms.unix;

Just copy-pasting a [comment I saw in another review about `platforms`](https://github.com/NixOS/nixpkgs/pull/291476#pullrequestreview-1907742373):

When you fix the platforms list this way, you are basically saying the upstream developers develop it for that specific platform only. A typical example is the `zsnes` emulator, written in x86 assembly.

I believe this is not the case here. Just remove this line:

```suggestion
```

Here around Nixpkgs we just wait for volunteers. Indeed a lot of people help keeping mpv and emacs on Darwin.

Until then, if ofborg fails then you can add something like

```nix
meta = { 
  ...
  broken = stdenv.isDarwin; # ofborg failed
}
```
