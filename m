From: "kaptcha0" <kaptcha0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_decent-sampler:_ardour_won=E2=80=99t_import_it?=
Date: Mon, 18 Aug 2025 23:59:14 +0000
Message-ID: <413200.c3198762075@nixpkgs.nixlore.dev>
In-Reply-To: <413200@nixpkgs.nixlore.dev>
References: <413200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413200#issuecomment-3198762075
X-GitHub-Login: kaptcha0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I eventually got this to work using this in my `configuration.nix` (courtesy of Perplexity):

```nix
let
  ardourFhs = pkgs.buildFHSEnv {
    name = "ardour-fhs";
    runScript = "ardour8"; # Command that runs inside the env
    targetPkgs =
      pkgs: with pkgs; [
        ardour
        freetype
        fontconfig
        alsa-lib
        nghttp2
      ];
  };
in
{
  environment.systemPackages = [ ardourFHS ];
}
```
