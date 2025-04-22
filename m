From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 16:12:16 +0000
Message-ID: <400760.rc2054434393@nixpkgs.nixlore.dev>
In-Reply-To: <400760.patch.b24513b56e0c@nixpkgs.nixlore.dev>
References: <400760@nixpkgs.nixlore.dev> <400760.patch.b24513b56e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400760#discussion_r2054434393
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    pyxdg
> +  ];
> +
> +  nativeCheckInputs = [
> +    versionCheckHook

This is functional, but it can be improved.
Currently [versionCheckHook](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) search the output of `${placeholder "out"}/bin/${pname} --help` to ascertain the version of `scspell`.

Not only is this quite a lot of output, this works by coincidence, as the only match is from this snippet
```console
scspell-x86_64-linux>   --use-builtin-base-dict
scspell-x86_64-linux>                         Use scspell's default wordlist as a base dictionary (/
scspell-x86_64-linux>                         nix/store/1rc83h4sa7mawna4zzn35wjc4x8jpbn3-python3.13-
scspell-x86_64-linux>                         scspell-2.3/lib/python3.13/site-
scspell-x86_64-linux>                         packages/scspell/data/dictionary.txt)
```

See if you can spot it 😄  I had to paste it into VSCode to see where the version was.

The linked document above recommends adding `versionCheckProgramArg`. This will work, and is more succinct when correctly applied, as the program's output is now only

```console
[nix-shell:~/.cache/nixpkgs-review/pr-400760]$ ./results/scspell-aarch64-darwin/bin/scspell  --version
scspell 2.3
```
