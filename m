From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use lua filters with `services.cgit`
Date: Thu, 22 Feb 2024 20:33:25 +0000
Message-ID: <290524.c1960269654@nixpkgs.nixlore.dev>
In-Reply-To: <290524@nixpkgs.nixlore.dev>
References: <290524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290524#issuecomment-1960269654
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I won't be of much help here, but I have two things to say:

1. I remember having a related issue: how to get a custom python env (suitable for source highlighting) into cgit. I've been running this ever since:

```nix
  services.lighttpd = {
    ...
    # Inject a python that can be used for this cgitrc snippet:
    # source-filter=${pkgs.cgit}/lib/cgit/filters/syntax-highlighting.py
    extraConfig = lib.mkAfter ''
      $HTTP["url"] =~ "^/cgit" {
        setenv.add-environment += (
          ${let
              pythonEnv = pkgs.python3.buildEnv.override {
                extraLibs = with pkgs.python3Packages; [ pygments ];
              };
              cgitPath = with pkgs; lib.makeBinPath [ pythonEnv ];
            in ''
            "PATH" => "${cgitPath}:" + env.PATH
          ''}
        )
      }
    '';
    ...
```

2. According to git log, these people also have interest in cgit: @schnusch, @alyssais, @Mindavi.
