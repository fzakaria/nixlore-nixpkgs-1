From: "davidsierradz" <davidsierradz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sun, 08 Jun 2025 22:12:56 +0000
Message-ID: <412589.c2954299872@nixpkgs.nixlore.dev>
In-Reply-To: <412589@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#issuecomment-2954299872
X-GitHub-Login: davidsierradz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming because @davidsierradz is installing both telescope-fzf-native-nvim and prettier into a profile that's configured with pathsToLink = [ "/" ]

My config:

```
environment = {
  pathsToLink = ["/share/zsh" "/share/applications"];
};
```

If it's a me problem feel free to ignore, for now this resolves my issue:

```
prettier = super.prettier.overrideAttrs (previous: {
  postInstall =
    (previous.postInstall or "")
    + ''
      rm $out/README.md
      rm $out/LICENSE
    '';
});
```
