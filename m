From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: make overridable
Date: Sat, 19 Apr 2025 16:07:03 +0000
Message-ID: <399999.rc2051515922@nixpkgs.nixlore.dev>
In-Reply-To: <399999.rc2051472033@nixpkgs.nixlore.dev>
References: <399999@nixpkgs.nixlore.dev> <399999.rc2051472033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399999#discussion_r2051515922
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -69,7 +69,7 @@ let
>    });
>  
>  in

I see your point now. When overriding nested attributes, eg. `pocket-id.frontend.src`, one should be able to do:
```nix
pocket-id.overrideAttrs (prev: {
  src = prev.fetchFromGitHub {
    hash = "";
  };
})
```
instead of:
```nix
pocket-id.overrideAttrs (prev: {
  frontend = prev.frontend.overrideAttrs {
    src = prev.fetchFromGitHub {
      hash = "";
    };
  };
};
```

Thanks for the idea, it's much simpler to use!
