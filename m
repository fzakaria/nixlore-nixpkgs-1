From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexical: init at 0.5.2
Date: Tue, 02 Apr 2024 02:31:30 +0000
Message-ID: <300802.rc1547063414@nixpkgs.nixlore.dev>
In-Reply-To: <300802.patch.086be0c0aebf@nixpkgs.nixlore.dev>
References: <300802@nixpkgs.nixlore.dev> <300802.patch.086be0c0aebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300802#discussion_r1547063414
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexical/package.nix b/pkgs/by-name/le/lexical/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  in ''
> +    substituteInPlace "$out/bin/start_lexical.sh" --replace 'elixir_command=' 'elixir_command="${elixir}/bin/"'
> +    rm "$out/bin/activate_version_manager.sh"
> +    ln -s ${activate_version_manager} "$out/bin/activate_version_manager.sh"
> +
> +    mv "$out/bin" "$out/binsh"
> +
> +    makeWrapper "$out/binsh/start_lexical.sh" "$out/bin/lexical" --set RELEASE_COOKIE lexical

```suggestion
  postInstall = ''
    substituteInPlace "$out/bin/start_lexical.sh" --replace 'elixir_command=' 'elixir_command="${elixir}/bin/"'

    mv "$out/bin" "$out/libexec"

    makeWrapper "$out/libexec/start_lexical.sh" "$out/bin/lexical" --set RELEASE_COOKIE lexical
```

Upstream could maybe clean this up some?
https://github.com/lexical-lsp/lexical/blob/bb1c1e3f66160653f95bd05af7589297233fec96/bin/start_lexical.sh#L7

`libexec` is a bit more standard than `binsh`, so better to use this. I considered getting rid of the extra directory completely, but I like only exposing `bin/lexical` to users.
