From: "ArtemChandragupta" <ArtemChandragupta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: magic-wormhole
Date: Wed, 10 Jul 2024 09:18:30 +0000
Message-ID: <325854.c2219987331@nixpkgs.nixlore.dev>
In-Reply-To: <325854@nixpkgs.nixlore.dev>
References: <325854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325854#issuecomment-2219987331
X-GitHub-Login: ArtemChandragupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I get different build error for this pkg:

```
      error: magic-wormhole-transit-relay-0.2.1 not supported for interpreter python3.12
┏━ 1 Errors: 
┃ error:
┃        … while calling the 'head' builtin
┃ 
┃          at /nix/store/yzkx7gx2cn73dh3c7zg5rvgkp3yli1cd-source/lib/attrsets.nix:1575:11:
┃ 
┃          1574|         || pred here (elemAt values 1) (head values) then
┃          1575|           head values
┃              |           ^
┃          1576|         else
┃ 
┃        … while evaluating the attribute 'value'
┃ 
┃          at /nix/store/yzkx7gx2cn73dh3c7zg5rvgkp3yli1cd-source/lib/modules.nix:821:9:
┃ 
┃           820|     in warnDeprecation opt //
┃           821|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
┃              |         ^
┃           822|         inherit (res.defsFinal') highestPrio;
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full trace)
┃ 
┃        error: magic-wormhole-transit-relay-0.2.1 not supported for interpreter python3.12
┣━━━                                                            
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 12:01:42 after 9s
Error: 
   0: Command exited with status Exited(1)

Location:
   src/commands.rs:151
```

I use unstable channel
