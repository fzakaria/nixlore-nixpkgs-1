From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: move web to arguments
Date: Tue, 11 Feb 2025 16:40:48 +0000
Message-ID: <380576.c2651386552@nixpkgs.nixlore.dev>
In-Reply-To: <380576@nixpkgs.nixlore.dev>
References: <380576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380576#issuecomment-2651386552
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually managed to make it work quite easy with the overrides, I ended up doing this.
> 
> ```nix
> pkgs.authelia.override {
>   web = pkgs.authelia.passthru.web.overrideAttrs (old: {
>     postPatch = old.postPatch + ''
>       substituteInPlace src/views/LoginPortal/FirstFactor/FirstFactorForm.tsx \
>         --replace-fail "const [rememberMe, setRememberMe] = useState(false)" "const [rememberMe, setRememberMe] = useState(true)"
>     '';
>   });
> }
> ```

By replacing the overriden argument from `web` to `authelia-web`, this seems to work well:
```nix
pkgs.authelia.override {
  authelia-web = ...;
} 
```

> Unsure if this is abusing the passthru, but it seems like a great solution

No idea either, I never saw it used like this, but if it works, it works ^^

> I've renamed web to authelia-web, but I'm not sure if I should have done it everywhere, or only in the arguments? Otherwise I should only use authelia-web in the arguments, and then in the let ... in , I should place web = authelia-web, and then just run with it :) Any opinion?

I have no strong opinion on this: what you've done is fine by me
