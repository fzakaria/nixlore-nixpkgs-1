From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Frida-tools update + frida-python update
Date: Sun, 05 Jan 2025 11:49:45 +0000
Message-ID: <362462.rc1903254268@nixpkgs.nixlore.dev>
In-Reply-To: <362462.rc1903253016@nixpkgs.nixlore.dev>
References: <362462@nixpkgs.nixlore.dev> <362462.rc1903253016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362462#discussion_r1903254268
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frida-tools/package.nix b/pkgs/by-name/fr/frida-tools/package.nix
> @@ -14,6 +18,7 @@ python3Packages.buildPythonApplication rec {
>      prompt-toolkit
>      colorama
>      frida-python
> +    websockets

The commit message should be fixed now. I tried to find other commits that did the same, but couldn't really find a good format. Hopefully this will suffice :)

I added websockets as I noticed it was missing, when I ran `frida-trace`. You can test this yourself, by building it without websockets, and trying to start `frida-trace`, then you should be presented with the following error.
```
Traceback (most recent call last):
  File "/nix/store/jjsjwzc4lr725yqcj2q3qag6wvl939i4-frida-tools-13.6.0/bin/.frida-trace-wrapped", line 6, in <module>
    from frida_tools.tracer import main
  File "/nix/store/jjsjwzc4lr725yqcj2q3qag6wvl939i4-frida-tools-13.6.0/lib/python3.12/site-packages/frida_tools/tracer.py", line 22, in <module>
    import websockets.asyncio.server
ModuleNotFoundError: No module named 'websockets'
```
