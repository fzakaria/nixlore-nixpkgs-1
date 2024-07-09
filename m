From: "returnofblank" <returnofblank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: OpenUSD
Date: Tue, 09 Jul 2024 00:28:41 +0000
Message-ID: <325663.c2215748252@nixpkgs.nixlore.dev>
In-Reply-To: <325663@nixpkgs.nixlore.dev>
References: <325663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325663#issuecomment-2215748252
X-GitHub-Login: returnofblank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a little searching and I think the issue comes from the `blender` package, or `blender-hip` for me. Removing it from my packages got rid of that error, but now I'm getting a new one.

```
building the system configuration...
error:
       … while calling the 'head' builtin

         at /nix/store/yzkx7gx2cn73dh3c7zg5rvgkp3yli1cd-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/yzkx7gx2cn73dh3c7zg5rvgkp3yli1cd-source/lib/modules.nix:821:9:

          820|     in warnDeprecation opt //
          821|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          822|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: sip-4.19.25 not supported for interpreter python3.12

```

![image](https://github.com/NixOS/nixpkgs/assets/131621582/51733de1-f611-41bb-a1d0-dae707b791aa)
