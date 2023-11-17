From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Fri, 17 Nov 2023 00:26:38 +0000
Message-ID: <267461.rc1396529889@nixpkgs.nixlore.dev>
In-Reply-To: <267461@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1396529889
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  doCheck = false; # cause the tests provided by marcel will read/write $HOME/.local/share/marcel and /tmp and use sudo
> +
> +  postFixup = ''
> +    substituteInPlace $out/bin/marcel \
> +    --replace python3 ${python3}/bin/python3
> +    wrapProgram $out/bin/marcel \
> +    --prefix PYTHONPATH : "$program_PYTHONPATH"
> +    '';

```suggestion
  postFixup = ''
    substituteInPlace $out/bin/marcel \
        --replace python3 ${python3}/bin/python3
    wrapProgram $out/bin/marcel \
        --prefix PATH : "$program_PATH:${bash}/bin" \
        --prefix PYTHONPATH : "$program_PYTHONPATH"
    '';
```
It's recommended to use indentation (4 spaces) in multiline shell commands.

Also, please add `$program_PATH` and `${bash}/bin` to `$PATH`.
- `$program_PATH` is just `$out/bin`, but this is variable is what the original python wrapper uses, so I'll recommend this. The reason this is used is for it to be able to find `farcel.py` (for running sudo commands)
- `${bash}/bin` is needed in case some weird person somehow doesn't have bash installed. (The program assumes that `bash` is available)
