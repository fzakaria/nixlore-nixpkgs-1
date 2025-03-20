From: "joeljosephreji" <joeljosephreji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell: Requesting option to select a shell in the package override
Date: Thu, 20 Mar 2025 01:40:07 +0000
Message-ID: <390873.c2738814328@nixpkgs.nixlore.dev>
In-Reply-To: <390873@nixpkgs.nixlore.dev>
References: <390873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390873#issuecomment-2738814328
X-GitHub-Login: joeljosephreji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emaryn unfortunately, even with the `runScript` override, I haven't been getting the `zsh` shell running inside the FHS. The output of `which $SHELL` is `zsh` but it is bash because when I try zoxide in the fhs env, I get the error: `bash: z: command not found`. If you would have the time, could you please help me debug this?

What I did in my home.packages list:
```
    (pkgs.conda.overrideAttrs (oldAttrs: {
        runScript = "zsh -l";
    }))
```
The outputs I was mentioning previously:
```
conda-shell-25.1.1-fhsenv:user@nixos:~/nixos-config$ which $SHELL
/run/current-system/sw/bin/zsh
conda-shell-25.1.1-fhsenv:user@nixos:~/nixos-config$ z
bash: z: command not found
```
