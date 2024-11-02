From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootterm: init at 0.5
Date: Sat, 02 Nov 2024 07:48:27 +0000
Message-ID: <352951.rc1826520621@nixpkgs.nixlore.dev>
In-Reply-To: <352951.patch.d90f320eb26d@nixpkgs.nixlore.dev>
References: <352951@nixpkgs.nixlore.dev> <352951.patch.d90f320eb26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352951#discussion_r1826520621
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootterm/package.nix b/pkgs/by-name/bo/bootterm/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      ease connection to ephemeral serial ports as found on various SBCs,
> +      and typically USB-based ones.
> +    '';
> +    homepage = "https://github.com/wtarreau/bootterm";
> +    license = licenses.mit;
> +    mainProgram = "bt";
> +    maintainers = with maintainers; [ deadbaed ];
> +    platforms = platforms.linux ++ platforms.darwin ++ platforms.freebsd;

```suggestion
  meta = {
    description = "Simple, reliable and powerful terminal to ease connection to serial ports";
    longDescription = ''
      BootTerm is a simple, reliable and powerful terminal designed to
      ease connection to ephemeral serial ports as found on various SBCs,
      and typically USB-based ones.
    '';
    homepage = "https://github.com/wtarreau/bootterm";
    license = lib.licenses.mit;
    mainProgram = "bt";
    maintainers = with lib.maintainers; [ deadbaed ];
    platforms = lib.platforms.unix;
```
