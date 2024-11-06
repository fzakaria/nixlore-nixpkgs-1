From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silverbullet crashes after restarting the service
Date: Wed, 06 Nov 2024 21:38:27 +0000
Message-ID: <354003.c2460835830@nixpkgs.nixlore.dev>
In-Reply-To: <354003@nixpkgs.nixlore.dev>
References: <354003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354003#issuecomment-2460835830
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for finding this out!

Works when I pin it to `deno_1`, this might be useful for other people:
```nix
services.silverbullet = {
  package = pkgs.silverbullet.override {
    deno = pkgs.deno_1;
  };
};
```

I assume downgrading it to `deno_1` in nixpkgs doesn't help much because it will be dropped soon. So we could either switch to that less stable edge version or wait for a new release depending on how far is that.
