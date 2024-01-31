From: "calops" <calops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq window turns blank after launch
Date: Wed, 31 Jan 2024 10:53:26 +0000
Message-ID: <264531.c1918864787@nixpkgs.nixlore.dev>
In-Reply-To: <264531@nixpkgs.nixlore.dev>
References: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531#issuecomment-1918864787
X-GitHub-Login: calops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired from [there](https://nixos.wiki/wiki/Logseq), this manages to launch logseq (and removes the weird electron flickering and input latency), although there's still the search index error:

```nix
logseq = prev.logseq.overrideAttrs (oldAttrs: {
  postFixup = ''
    makeWrapper ${prev.electron}/bin/electron $out/bin/${oldAttrs.pname} \
      --add-flags $out/share/${oldAttrs.pname}/resources/app \
      --add-flags "--ozone-platform-hint=auto"
  '';
});
```
