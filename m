From: "c3r5b8" <c3r5b8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Tue, 18 Aug 2026 14:31:24 +0000
Message-ID: <363068.c5329648569@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5329648569
X-GitHub-Login: c3r5b8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found another hack

But it breaks theme preview in setting and requires rebuilding whole plasma (on my ryzen 7 5700x3d it took 40 minutes)

```nix
    (final: prev: {
      kdePackages = prev.kdePackages.overrideScope (kfinal: kprev: {
        ksvg = kprev.ksvg.overrideAttrs (old: {
          patches =
            (old.patches or [])
            ++ [
              (prev.writeText "ksvg.patch" ''
                --- a/src/ksvg/private/imageset_p.cpp
                +++ b/src/ksvg/private/imageset_p.cpp
                @@ -244,6 +244,13 @@
                         }
                     }

                +    if (image == QLatin1String("colors")) {
                +        if (cache) {
                +            discoveries.insert(image, QString());
                +        }
                +        return QString();
                +    }
                +
                     QString search;

                     // TODO: use also QFileSelector::allSelectors?

              '')
            ];
        });
      });
    })

```
