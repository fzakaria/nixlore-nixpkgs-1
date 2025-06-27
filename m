From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typeinc: init at 1.0.1
Date: Fri, 27 Jun 2025 13:55:37 +0000
Message-ID: <418369.rc2172101696@nixpkgs.nixlore.dev>
In-Reply-To: <418369.rc2172057503@nixpkgs.nixlore.dev>
References: <418369@nixpkgs.nixlore.dev> <418369.rc2172057503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418369#discussion_r2172101696
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typeinc/package.nix b/pkgs/by-name/ty/typeinc/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  postInstall = ''
> +    installManPage docs/man/typeinc.1
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;

I'm sure the latest version is v1.0.2, but checking gives an error. Can I skip the check?
```
typeinc> Executing versionCheckPhase
typeinc> Did not find version 1.0.2 in the output of the command /nix/store/n24brhzr44vsdjzc9fvkqxksiv1h3q2i-typeinc-1.0.2/bin/typeinc --help
typeinc> usage: typeinc [-h] [-v] [-s] [-w WORDS] [-r RANKLIST]
typeinc> Typing Speed Test- Typeinc. A cool ncurses based typing test.
typeinc> Set your own difficulty level and test the abilities of your typing skills.
typeinc> For more information, visit official Github Page: https://github.come/AnirudhG07/Typeinc
typeinc> Note: Please run the program on full screen mode since the UI is designed for full screen.
typeinc>     ~ BE THE FASTEST TYPAA YOU COULD EVER BE ~
typeinc> options:
typeinc>   -h, --help            show this help message and exit
typeinc>   -v, --version         Show the version of the program.
typeinc>   -s, --score           Calculate hypothetical score for input figures.
typeinc>   -w, --words WORDS     Get random English words from our wordlist. Max 7500
typeinc>   -r, --ranklist RANKLIST
typeinc>                         Display the top 10 scores for input difficulty level.
typeinc> Did not find version 1.0.2 in the output of the command /nix/store/n24brhzr44vsdjzc9fvkqxksiv1h3q2i-typeinc-1.0.2/bin/typeinc --version
typeinc> Typeinc - version 1.0.1
error: builder for '/nix/store/8azaklxwgqx6kq5780qx1lzsph94r0h6-typeinc-1.0.2.drv' failed with exit code 2;
       last 25 log lines:
       > Rewriting #!/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13 to #!/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4
       > wrapping `/nix/store/n24brhzr44vsdjzc9fvkqxksiv1h3q2i-typeinc-1.0.2/bin/typeinc'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 1.0.2 in the output of the command /nix/store/n24brhzr44vsdjzc9fvkqxksiv1h3q2i-typeinc-1.0.2/bin/typeinc --help
       > usage: typeinc [-h] [-v] [-s] [-w WORDS] [-r RANKLIST]
       >
       > Typing Speed Test- Typeinc. A cool ncurses based typing test.
       > Set your own difficulty level and test the abilities of your typing skills.
       > For more information, visit official Github Page: https://github.come/AnirudhG07/Typeinc
       > Note: Please run the program on full screen mode since the UI is designed for full screen.
       >
       >     ~ BE THE FASTEST TYPAA YOU COULD EVER BE ~
       >
       > options:
       >   -h, --help            show this help message and exit
       >   -v, --version         Show the version of the program.
       >   -s, --score           Calculate hypothetical score for input figures.
       >   -w, --words WORDS     Get random English words from our wordlist. Max 7500
       >   -r, --ranklist RANKLIST
       >                         Display the top 10 scores for input difficulty level.
       > Did not find version 1.0.2 in the output of the command /nix/store/n24brhzr44vsdjzc9fvkqxksiv1h3q2i-typeinc-1.0.2/bin/typeinc --version
       > Typeinc - version 1.0.1
       For full logs, run 'nix log /nix/store/8azaklxwgqx6kq5780qx1lzsph94r0h6-typeinc-1.0.2.drv'.
```
