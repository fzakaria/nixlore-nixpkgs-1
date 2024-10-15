From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tanglet: init at 1.6.5
Date: Tue, 15 Oct 2024 21:55:00 +0000
Message-ID: <336681.rc1802062134@nixpkgs.nixlore.dev>
In-Reply-To: <336681.patch.75472e4aed41@nixpkgs.nixlore.dev>
References: <336681@nixpkgs.nixlore.dev> <336681.patch.75472e4aed41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336681#discussion_r1802062134
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tangle/package.nix b/pkgs/by-name/ta/tangle/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      and if you get extra time when you find a word.
> +    '';
> +    homepage = "https://gottcode.org/tanglet/";
> +    license = [ licenses.gpl3Only ];
> +    maintainers = [ maintainers.lucastso10 ];
> +    platforms = platforms.linux;
> +  };
> +}

It is better to avoid `with lib;` whenever possible
```suggestion
  meta = {
    description = "Single player word finding game based on Boggle";
    mainProgram = "tanglet";
    longDescription = ''
      Tanglet is a single player word finding game based on Boggle. The object
      of the game is to list as many words as you can before the time runs out.
      There are several timer modes that determine how much time you start with,
      and if you get extra time when you find a word.
    '';
    homepage = "https://gottcode.org/tanglet/";
    license = lib.licenses.gpl3Only;
    maintainers = [ lib.maintainers.lucastso10 ];
    platforms = lib.platforms.linux;
  };
}
```
