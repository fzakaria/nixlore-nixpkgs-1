From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add disableUserList option
Date: Fri, 19 Jan 2024 08:08:49 +0000
Message-ID: <281876.c1899943905@nixpkgs.nixlore.dev>
In-Reply-To: <281876@nixpkgs.nixlore.dev>
References: <281876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281876#issuecomment-1899943905
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pull request.

Though, in the spirit of [RFC 42](https://github.com/NixOS/rfcs/blob/c65c8321782b40844167beb48818471f70900d9d/rfcs/0042-config-option.md), I am not a fan of exposing random obscure config options that can be easily added by user themselves:

```nix
{
  programs.dconf.profiles.gdm.databases = [
    {
      settings = {
        "org/gnome/login-screen" = {
          disable-user-list = true;
        };
      };
    }
  ];
}
```

The eventual GSettings NixOS module might be a good place for this since it will support all settings in GSettings schema automatically but until then I am inclined to reject such patches.

I acknowledge there is a precedent in https://github.com/NixOS/nixpkgs/pull/165298, but that sneaked past me and should probably be reverted.
