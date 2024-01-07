From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default port value in Nebula service causes issues on local networks / lighthouse inside same NAT
Date: Sun, 07 Jan 2024 00:58:49 +0000
Message-ID: <277066.c1879900130@nixpkgs.nixlore.dev>
In-Reply-To: <277066@nixpkgs.nixlore.dev>
References: <277066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277066#issuecomment-1879900130
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My thought is that a change should meet the following requirements:

- Per https://nixos.org/manual/nixos/stable/#sec-option-declarations set `default = null` and `defaultText` to something like:

```
lib.literalExpression ''
if (config.services.nebula.networks.''${name}.isLighthouse
  || config.services.nebula.networks.''${name}.isRelay) then
4242
else
  0;
```

- Set the actual _value_ appropriately in the module with an expression like the above if the input is null.
- If (isLighthouse or isRelay) and the final port evaluates to 0, we should warn, since this config will probably result in connectivity issues.
- There should be a test for this.

I am split on whether to backport this. While this is a bug, people may have relied on the default port to NAT port forward from routers to a Nebula node that is not a lighthouse or a relay. As such the new default may impede connectivity on restrictive NATs, so this is also a breaking change.
